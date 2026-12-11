package ma.est.clubs.domain;

import java.time.LocalDateTime;

/** Table inscription : un membre inscrit à un événement. */
public class Inscription {

    private int id;
    private int idMembre;                   // clé étrangère -> membre
    private int idEvenement;                // clé étrangère -> evenement
    private LocalDateTime dateInscription;

    public Inscription() { }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getIdMembre() { return idMembre; }
    public void setIdMembre(int idMembre) { this.idMembre = idMembre; }

    public int getIdEvenement() { return idEvenement; }
    public void setIdEvenement(int idEvenement) { this.idEvenement = idEvenement; }

    public LocalDateTime getDateInscription() { return dateInscription; }
    public void setDateInscription(LocalDateTime dateInscription) { this.dateInscription = dateInscription; }
}
