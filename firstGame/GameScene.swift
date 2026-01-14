//
//  GameScene.swift
//  firstGame
//
//  Created by PARKER LETAK on 1/14/26.
//

import SpriteKit
import GameplayKit

class GameScene: SKScene, SKPhysicsContactDelegate {
    
    var character: SKSpriteNode!
    let cam = SKCameraNode()
    
    override func didMove(to view: SKView) {
        
        character = self.childNode(withName: "character") as? SKSpriteNode
        self.camera = cam
        
        physicsWorld.contactDelegate = self

        
    }
    
    func didBegin(_ contact: SKPhysicsContact) {
        //print("hit")
        if contact.bodyA.node?.name == "spike" && contact.bodyB.node?.name == "character"{
            //print("die")
            reset()
        }
        if contact.bodyB.node?.name == "spike" && contact.bodyA.node?.name == "character"{
            //print("die")
            reset()
        }
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        
        jump()
        
    }
    
    func jump(){
            character.physicsBody?.velocity.dy = 550
    }
    
    override func update(_ currentTime: TimeInterval) {
        
        cam.position = character.position
        character.physicsBody?.velocity.dx = 500
        
    }
    
    func reset(){
        var respawn = SKAction.moveTo(x: -627, duration: 1)
        character.run(respawn)
    }
    
    
}
