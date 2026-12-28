package ma.ens.springbash.web;
import ma.ens.springbash.entity.DeploymentEvent;
import ma.ens.springbash.repository.DeploymentEventRepository;
import org.springframework.web.bind.annotation.*;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.beans.factory.annotation.Value;
import java.util.*;
@RestController
public class StatusController {
    private final DeploymentEventRepository repository;
    private final String port;
    public StatusController(DeploymentEventRepository repository,@Value("${server.port}") String port){
        this.repository=repository;this.port=port;
    }
    @Bean CommandLineRunner initialize(){return args->repository.save(new DeploymentEvent("Application Spring Boot démarrée"));}
    @GetMapping("/api/status")
    public Map<String,Object> status(){
        return Map.of("application","SpringBash","port",port,"pid",ProcessHandle.current().pid(),
             "database","H2","events",repository.findAll(),"count",repository.count());
    }
}
