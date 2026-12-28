package ma.ens.springbash.entity;
import jakarta.persistence.*;
import java.time.LocalDateTime;
@Entity
public class DeploymentEvent {
    @Id @GeneratedValue(strategy=GenerationType.IDENTITY)
    private Long id;
    private String message;
    private LocalDateTime startedAt;
    protected DeploymentEvent(){}
    public DeploymentEvent(String message){this.message=message;this.startedAt=LocalDateTime.now();}
    public Long getId(){return id;}
    public String getMessage(){return message;}
    public LocalDateTime getStartedAt(){return startedAt;}
}
