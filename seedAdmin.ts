import { db } from './src/lib/firebase';
import { collection, addDoc, getDocs, query, where } from 'firebase/firestore';

async function seedAdmin() {
    try {
        const usersRef = collection(db, 'users');
        const q = query(usersRef, where('username', '==', 'r.silverio'));
        const snapshot = await getDocs(q);

        if (!snapshot.empty) {
            console.log('Admin user already exists');
            return;
        }

        await addDoc(usersRef, {
            username: 'r.silverio',
            password: '1421',
            name: 'Ramon Silverio',
            role: 'admin'
        });
        console.log('Admin user created successfully');
    } catch (error) {
        console.error('Error creating admin user:', error);
    }
}

seedAdmin();
