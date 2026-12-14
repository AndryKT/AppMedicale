package controller;

import jakarta.persistence.EntityManager;
import java.time.LocalDate;
import java.util.List;
import model.ModelAndView;
import model.Patient;
import model.Personne;
import service.PatientMessageProducer;
import model.MySession;

@Controller
public class PatientController {

    // @Auth(roles = {"ADMIN", "Médecin"})
    // @JsonResponse
    @UrlMapping(value = "/patient", method = "GET")
    public ModelAndView afficherPagePatient(@Param("q") String recherche, EntityManager entityManager) {
        return afficherListe(entityManager, recherche);
    }

    @UrlMapping(value = "/patient/detail", method = "GET")
    public ModelAndView afficherFichePatient(@Param("id") Long id, EntityManager entityManager) {
        Patient patient = entityManager.find(Patient.class, id);
        if (patient == null) {
            return afficherListe(entityManager, null);
        }

        ModelAndView modelAndView = new ModelAndView("/pages/FichePatient.jsp");
        modelAndView.addObject("patient", patient);
        return modelAndView;
    }

    @UrlMapping(value = "/patient/form", method = "GET")
    public ModelAndView afficherFormPatient() {
        return new ModelAndView("/pages/Creationpatient.jsp");
    }

    @UrlMapping(value = "/patient/creer", method = "POST")
    public ModelAndView creerPatient(
            Patient patient,
            @Param("personne.dateNaissance") String dateNaissance,
            EntityManager entityManager) {
        patient.getPersonne().setDateNaissance(LocalDate.parse(dateNaissance));
        entityManager.getTransaction().begin();
        entityManager.persist(patient);
        entityManager.getTransaction().commit();
        try {
            PatientMessageProducer.envoyer(
                    patient.getId(),
                    patient.getPersonne().getNom()
            );
        } catch (Exception exception) {
            exception.printStackTrace();
        }

        return new ModelAndView("redirect:/patient");
    }

    @UrlMapping(value = "/patient/modifier", method = "GET")
    public ModelAndView afficherFormModification(@Param("id") Long id, EntityManager entityManager) {
        Patient patient = entityManager.find(Patient.class, id);
        if (patient == null) {
            return afficherListe(entityManager, null);
        }

        ModelAndView modelAndView = new ModelAndView("/pages/ModifPatient.jsp");
        modelAndView.addObject("patient", patient);
        return modelAndView;
    }

    @UrlMapping(value = "/patient/modifier", method = "POST")
    public ModelAndView modifierPatient(
            Patient patient,
            @Param("personne.dateNaissance") String dateNaissance,
            EntityManager entityManager) {
        Patient existant = entityManager.find(Patient.class, patient.getId());
        if (existant == null) {
            return new ModelAndView("redirect:/patient");
        }

        existant.getPersonne().setNom(patient.getPersonne().getNom());
        existant.getPersonne().setPrenom(patient.getPersonne().getPrenom());
        existant.getPersonne().setDateNaissance(LocalDate.parse(dateNaissance));
        existant.getPersonne().setSexe(patient.getPersonne().getSexe());
        existant.getPersonne().setTelephone(patient.getPersonne().getTelephone());
        existant.getPersonne().setEmail(patient.getPersonne().getEmail());
        existant.getPersonne().setAdresse(patient.getPersonne().getAdresse());

        entityManager.getTransaction().begin();
        entityManager.getTransaction().commit();
        return new ModelAndView("redirect:/patient");
    }

    @UrlMapping(value = "/patient/supprimer", method = "POST")
    public ModelAndView supprimerPatient(@Param("id") Long id, EntityManager entityManager) {
        Patient patient = entityManager.find(Patient.class, id);
        if (patient != null) {
            entityManager.getTransaction().begin();
            entityManager.remove(patient);
            entityManager.getTransaction().commit();
        }
        return new ModelAndView("redirect:/patient");
    }

    // private ModelAndView afficherListe(EntityManager entityManager, String recherche) {
    //     List<Patient> patients;
    //     if (recherche == null || recherche.isBlank()) {
    //         patients = entityManager
    //                 .createQuery("SELECT p FROM Patient p ORDER BY p.id", Patient.class)
    //                 .getResultList();
    //     } else {
    //         String filtre = "%" + recherche.trim().toLowerCase() + "%";
    //         patients = entityManager
    //                 .createQuery(
    //                         "SELECT p FROM Patient p WHERE LOWER(p.nom) LIKE :filtre "
    //                                 + "OR LOWER(p.prenom) LIKE :filtre ORDER BY p.id",
    //                         Patient.class)
    //                 .setParameter("filtre", filtre)
    //                 .getResultList();
    //     }
    //     ModelAndView modelAndView = new ModelAndView("/pages/ListePatient.jsp");
    //     modelAndView.addObject("patients", patients);
    //     modelAndView.addObject("recherche", recherche == null ? "" : recherche);
    //     return modelAndView;
    // }
    private ModelAndView afficherListe(EntityManager entityManager, String recherche) {
        List<Patient> patients;
        if (recherche == null || recherche.isBlank()) {
            patients = entityManager
                    .createQuery(
                            "SELECT p FROM Patient p JOIN FETCH p.personne ORDER BY p.id",
                            Patient.class)
                    .getResultList();
        } else {
            String filtre = "%" + recherche.trim().toLowerCase() + "%";
            patients = entityManager
                    .createQuery(
                            "SELECT p FROM Patient p JOIN p.personne "
                            + "WHERE LOWER(p.personne.nom) LIKE :filtre "
                            + "OR LOWER(p.personne.prenom) LIKE :filtre ORDER BY p.id",
                            Patient.class)
                    .setParameter("filtre", filtre)
                    .getResultList();
        }

        ModelAndView modelAndView = new ModelAndView("/pages/ListePatient.jsp");
        modelAndView.addObject("patients", patients);
        modelAndView.addObject("recherche", recherche == null ? "" : recherche);
        return modelAndView;
    }
}
