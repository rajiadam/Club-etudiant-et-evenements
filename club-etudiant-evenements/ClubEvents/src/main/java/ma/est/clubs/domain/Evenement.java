package ma.est.clubs.domain;

import java.time.LocalDateTime;

/** Table evenement : un événement d'une catégorie. */
public class Evenement {

    private int id;
    private int idCategorie;          // clé étrangère -> categorie
    private String titre;
    private String description;
    private String lieu;
    private LocalDateTime dateDebut;  // DATETIME en SQL
    private int capacite;

    public Evenement() { }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getIdCategorie() { return idCategorie; }
    public void setIdCategorie(int idCategorie) { this.idCategorie = idCategorie; }

    public String getTitre() { return titre; }
    public void setTitre(String titre) { this.titre = titre; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getLieu() { return lieu; }
    public void setLieu(String lieu) { this.lieu = lieu; }

    public LocalDateTime getDateDebut() { return dateDebut; }
    public void setDateDebut(LocalDateTime dateDebut) { this.dateDebut = dateDebut; }

    public int getCapacite() { return capacite; }
    public void setCapacite(int capacite) { this.capacite = capacite; }
}
