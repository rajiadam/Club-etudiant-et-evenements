package ma.est.clubs.domain;

/** Table compte : identifiant de connexion (admin ou membre). */
public class Compte {

    private int id;
    private String identifiant;
    private Role role;
    private Integer idMembre;      // Integer (pas int) : NULL pour un ADMIN
    private byte[] sel;            // sel_mot_de_passe        BINARY(16)
    private byte[] empreinte;      // empreinte_mot_de_passe  BINARY(32)
    private int iterations;        // iterations_mot_de_passe

    public Compte() { }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getIdentifiant() { return identifiant; }
    public void setIdentifiant(String identifiant) { this.identifiant = identifiant; }

    public Role getRole() { return role; }
    public void setRole(Role role) { this.role = role; }

    public Integer getIdMembre() { return idMembre; }
    public void setIdMembre(Integer idMembre) { this.idMembre = idMembre; }

    public byte[] getSel() { return sel; }
    public void setSel(byte[] sel) { this.sel = sel; }

    public byte[] getEmpreinte() { return empreinte; }
    public void setEmpreinte(byte[] empreinte) { this.empreinte = empreinte; }

    public int getIterations() { return iterations; }
    public void setIterations(int iterations) { this.iterations = iterations; }
}
