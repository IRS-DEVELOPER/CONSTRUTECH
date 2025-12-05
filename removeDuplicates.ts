import { db } from './src/lib/firebase';
import { collection, getDocs, deleteDoc, doc, query, where, orderBy } from 'firebase/firestore';

async function removeDuplicates() {
    try {
        const usersRef = collection(db, 'users');
        // Get all users with username 'r.silverio'
        const q = query(usersRef, where('username', '==', 'r.silverio'));
        const snapshot = await getDocs(q);

        if (snapshot.size <= 1) {
            console.log('No duplicates found or only one user exists.');
            return;
        }

        console.log(`Found ${snapshot.size} entries for r.silverio. Cleaning up...`);

        // Sort by ID (or creation time if we had it, but ID is random so we just keep the first one we see)
        // In a real app we'd want to keep the one with the most data or oldest timestamp
        // For now, just keep the first one in the snapshot and delete the rest
        let kept = false;
        const deletions = [];

        snapshot.forEach((document) => {
            if (!kept) {
                console.log(`Keeping user with ID: ${document.id}`);
                kept = true;
            } else {
                console.log(`Deleting duplicate with ID: ${document.id}`);
                deletions.push(deleteDoc(doc(db, 'users', document.id)));
            }
        });

        await Promise.all(deletions);
        console.log('Duplicates removed successfully.');

    } catch (error) {
        console.error('Error removing duplicates:', error);
    }
}

removeDuplicates();
