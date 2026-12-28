package ma.ens.springbash.repository;
import ma.ens.springbash.entity.DeploymentEvent;
import org.springframework.data.jpa.repository.JpaRepository;
public interface DeploymentEventRepository extends JpaRepository<DeploymentEvent,Long>{}
