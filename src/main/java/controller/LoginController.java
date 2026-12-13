package controller;

import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import model.ModelAndView;
import model.MySession;
import controller.Param;

@Controller
public class LoginController {

    @UrlMapping(value = "/login", method = "POST")
    public ModelAndView login(
            @Param("login") String login,
            @Param("password") String motDePasse,
            MySession session,
            EntityManager entityManager) {
        ModelAndView vue = new ModelAndView("index.jsp");

        if (login == null || login.isBlank() || motDePasse == null || motDePasse.isBlank()) {
            vue.addObject("erreur", "Veuillez renseigner votre identifiant et votre mot de passe.");
            return vue;
        }

        try {
            Object[] utilisateur = (Object[]) entityManager.createNativeQuery(
                    "SELECT id, login, id_personne, id_type_user "
                    + "FROM utilisateur "
                    + "WHERE login = :login AND mdp = :motDePasse "
                    + "AND compte_actif = TRUE")
                    .setParameter("login", login.trim())
                    .setParameter("motDePasse", motDePasse)
                    .getSingleResult();

            session.add("utilisateurConnecte", utilisateur[0]);
            session.add("login", utilisateur[1]);
            session.add("idPersonne", utilisateur[2]);
            session.add("idTypeUtilisateur", utilisateur[3]);

            ModelAndView accueil = new ModelAndView("/pages/Accueil.jsp");
            accueil.addObject("login", utilisateur[1]);
            return accueil;
        } catch (NoResultException exception) {
            vue.addObject("erreur", "Identifiant ou mot de passe incorrect.");
            return vue;
        }
    }
}
