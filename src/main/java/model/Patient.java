package model;

import java.time.LocalDate;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;

@Entity
@Table(name = "patient")
public class Patient {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @OneToOne(cascade = CascadeType.ALL, orphanRemoval = true, optional = false)
    @JoinColumn(name = "id_personne", nullable = false, unique = true)
    private Personne personne;

    public Patient() {
        this.personne = new Personne();
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Personne getPersonne() {
        return personne;
    }

    public void setPersonne(Personne personne) {
        this.personne = personne;
    }

    private Personne personne() {
        if (personne == null) {
            personne = new Personne();
        }
        return personne;
    }

    public String getNom() {
        return personne == null ? null : personne.getNom();
    }

    public void setNom(String valeur) {
        personne().setNom(valeur);
    }

    public String getPrenom() {
        return personne == null ? null : personne.getPrenom();
    }

    public void setPrenom(String valeur) {
        personne().setPrenom(valeur);
    }

    public LocalDate getDateNaissance() {
        return personne == null ? null : personne.getDateNaissance();
    }

    public void setDateNaissance(LocalDate valeur) {
        personne().setDateNaissance(valeur);
    }

    public String getAdresse() {
        return personne == null ? null : personne.getAdresse();
    }

    public void setAdresse(String valeur) {
        personne().setAdresse(valeur);
    }

    public String getTelephone() {
        return personne == null ? null : personne.getTelephone();
    }

    public void setTelephone(String valeur) {
        personne().setTelephone(valeur);
    }

    public String getEmail() {
        return personne == null ? null : personne.getEmail();
    }

    public void setEmail(String valeur) {
        personne().setEmail(valeur);
    }

    public String getSexe() {
        Integer sexe = personne == null ? null : personne.getSexe();
        return sexe == null ? null : sexe == 1 ? "M" : "F";
    }

    public void setSexe(String valeur) {
        personne().setSexe("M".equalsIgnoreCase(valeur) ? 1 : 2);
    }
}
