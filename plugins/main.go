package main

import (
	"context"
	"fmt"

	"github.com/hashicorp/packer-plugin-sdk/packer"
	"github.com/hashicorp/packer-plugin-sdk/plugin"
)

type Provisioner struct {
	Message string `mapstructure:"message"`
}

func (p *Provisioner) ConfigSpec() packer.ConfigSpec {
	return packer.ConfigSpec{
		"message": packer.ConfigSpecAttribute{
			Type:     "string",
			Required: true,
		},
	}
}

func (p *Provisioner) Prepare(raws ...interface{}) error {
	// No validation needed for this minimal example
	return nil
}

func (p *Provisioner) Provision(
	ctx context.Context,
	ui packer.Ui,
	comm packer.Communicator,
	data map[string]interface{},
) error {

	ui.Say("Hello provisioner starting...")
	ui.Say(fmt.Sprintf("Message: %s", p.Message))

	// Run a remote command (like `ssh`)
	cmd := &packer.RemoteCmd{
		Command: "echo 'Hello from Go provisioner' > /tmp/hello.txt",
	}

	if err := comm.Start(cmd); err != nil {
		return err
	}

	ui.Say("Hello provisioner finished.")
	return nil
}

func main() {
	plugin.NewSet().
		RegisterProvisioner("hello", new(Provisioner)).
		Run()
}
