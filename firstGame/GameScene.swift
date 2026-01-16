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
    var scoreLabel: SKLabelNode!
    var score = 0
    var removedArray: [SKSpriteNode] = []
    
    override func didMove(to view: SKView) {
        
        character = self.childNode(withName: "character") as? SKSpriteNode
        scoreLabel = self.childNode(withName: "scoreLabel") as? SKLabelNode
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
        
        
        if contact.bodyA.node?.name == "coin" && contact.bodyB.node?.name == "character"{
            removedArray.append(contact.bodyA.node as! SKSpriteNode)
            contact.bodyA.node?.removeFromParent()
            score += 1
            scoreLabel.text = "\(score)"
        }
        if contact.bodyB.node?.name == "coin" && contact.bodyA.node?.name == "character"{
            removedArray.append(contact.bodyB.node as! SKSpriteNode)
            contact.bodyB.node?.removeFromParent()
            score += 1
            scoreLabel.text = "\(score)"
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
        scoreLabel.position.x = character.position.x
        scoreLabel.position.y = character.position.y + 140
    }
    
    func reset(){
        var respawn = SKAction.moveTo(x: -627, duration: 0)
        score = 0
        scoreLabel.text = "\(score)"
        //contact.bodyA.node?.addChild(body)
        
        for child in removedArray{
            self.addChild(child)
        }
        
        removedArray.removeAll()
        
        character.run(respawn)
    }
    
    
}
