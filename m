Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828018;
	b=gbrFjuDpBj8Gv/Rfeq7DYz5q5oWDjvwzxdKvkOueuWi2UZCeop+J+i86mfzPP/I/NH2J
	 eo2VRH3vdb/3TNBZFk2Qxo/tUJgUTBwwaP03cVWPOrFSczPZKtM4J+IADUrW/qD/Dj4UJ
	 LMBUlXlcYkfpQishEHrnSMUwYy5TBChylMdmOy3UwQ9yZqpdwID/QSFyG3wYvK0Idgnnx
	 JAff0/8RjCMWgNGX4UCHgwqTRpPMADvbKMLqrW6YxvIjsBncVPw+3poPd65WvSO6+9b0K
	 ed1dp9twAI9oGd+TUOq+S797ZVXoIHItVwZ0/THvVaguOBwj0CVhQJcppoo93tB/wJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GKHHDSiyqJM2bTXDFhp3xfoIPctZZ3WlZjzR4LQN6TI=;
	b=b6Vnxb/W3xwpkHP24ahG6cIbrz0AGQXZQmHb25Dck+qQNQMRx9kP8buAKgivuOhS47hI
	 YcwRgEOVMc5dmb/mI8ejOdqOew3+LZ3+9xvh8mzfd+naqpVlfdDHUk8ZyTJwg52s9/DAp
	 nZ1+1vfSbrJk5UrZL7t7jwXiRAvalEKutV8ZLRSSl6wuhkhzqPpJFdpEfqb6sEQ05JJcI
	 GnRwPgw4f8H8L3iSRpkRsJeX5mTCdbF7xc8k2JTBuNaBVMLwfPXmIzD0Djj2FAv6s3Khh
	 voGm2Pitnep/qkWI3CMGT+R1+e7sBryxeudmotUSmyaM3ZvOwbkCEwBxQ7m+M2Sl6kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nCCITctv;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F17C606DE1E
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 14:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F17C606DE1E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nCCITctv
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso1022696a12.3
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 06:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796828016; x=1797432816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GKHHDSiyqJM2bTXDFhp3xfoIPctZZ3WlZjzR4LQN6TI=;
        b=nCCITctvbu8PR1KYDvsjuj+nCFT3Oup2siJpsakLht6bj7waraBxGpehdqx3eoyEmC
         6xQU7h0oWl50iiU+E89vVzFysmD3AXFnW5VruYvNxDYLQlCkkjlbn62XsQhcX/y7NHcg
         2vPwK/8x5FIfxUHSCw9PRPDPhdgtALBI7bAezfBoEvzIW1vfqckmkrCEYwzcL+JMxiq0
         m47WTCAi5u90x5XbwKlkXoecZ6YhW4B/gtWqp2E9buvgrcFO+isIN0NCGX1ZmpnGqbRw
         dnG2nnl+Rcry29o7KrdBAUZIm2V9fQQ6rwvMAXwsbaMXu946esLWNmRhbSm4cPVOye06
         jySA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828016; x=1797432816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GKHHDSiyqJM2bTXDFhp3xfoIPctZZ3WlZjzR4LQN6TI=;
        b=Fhl+VQAJY85Xfp1GeLVcUoHG7tpPWwrCGz/iWFQa3aFCjeizWmIslCnH/kg3R1a7k+
         wleaRQlmb9IV96K0dPpa4vuwq2dh59GWzuc9UiO7Y4WJJFBzR897nyb+NccQKPwHaykY
         ACU8r3+Q7OzU8GQmR5dNapL/ZZl6u2hinsMXBr9AM8tgZnu8RjmmjWLu6fv0WvG3DUJf
         eqnoHKpjnTaCky6AYtcqZ/Pq7dfZ0YhEQrhWlXo1GN4BH8YeRMbK0vLMDZdrGtFEu5J5
         KsOtlXWebVZ5D/0Gm21anPic+DFo3eqLqJ0ryNMU66XQJrC7gd5zwtKoE4IPau7sqqiC
         MA+g==
X-Forwarded-Encrypted: i=1; AL+hErGgaW+P5EUjf/hBXm1UfRz/ZxBESM0g1036E3eG0vm6/DuZ6w06mckeA4t7vkbeTilejfDLLVxV3IrW+2o0OMc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNsI9crxtsF6JLtdgtJoUkaMivAti/1LpTuehI3p/ksXfDxLtl
	c9L60Bh+peatPkUqS6XIOPZ7lb++UM7ibS3AAglxqSFxejXRBADFady0RQ3xEEwYjswI
X-Gm-Gg: AZFdTZeFIoxGj3Xo2X28/DH50RFwyftUJFLsAyfHMzYJwcFyY9TnmY9BvOLOFjXwv8n
	/VsVd9J4z7TVRP5ggLlD20BAuLe8H8Ih/TIUKLhro+4GP/fVhU1Wop+BTvDTF9cUBhqHfYujft3
	jNgM+cpXmI5SqRdaah76vGhNDE3eTtTvVjGNiLtElr0z5yYrPmZMHxhtvMakdifo4Adem0+Gw7r
	7gmPXEytijSrtteNgLDSQ2Ed4SUSlupAhYFWyl+NWQPYpHE8o29CRORUOwNGLJCYMDyXakh3F5d
	dZ2gJrigcVvsMPhyOMWQar7wIFt+mgmsr5zezOBVXbx7Z6q0yy4hliEWk9dN8k4+dBVFokWCl26
	NVCkPXzIdHBeEPTOquIlqQV+rRy09+xsAtf5KJYrqZaPyDdX6vtLJum4opYWwttMun7IQmN8Hbv
	Y/qw+4dTI3ehUG69djClLh3bsJaePQlJopcyR3AJmghLhSP8FSLNNfDECSdIDSnjKx/CnHsLq+f
	dWJAPLuLz8fy4WFJRZChR4NzWQIInKzo9BpdyarkK/ZF40mCGq3i+6CkaO6LRWuFy3l/C4p6D1L
	vVREXziJO8bO7Vk26dw4eb1zlOUBVRTRJapzE1zNOm9e/NZE9b2YN+dFzm91cxGeaftBbf+21Bd
	jLzQ=
X-Received: by 2002:a05:6402:2420:b0:6b7:245a:a509 with SMTP id 4fb4d7f45d1cf-6be6600e7eamr1672944a12.40.1796828015719;
        Wed, 09 Dec 2026 06:53:35 -0800 (PST)
Received: from alex-t14g7.localdomain (tmo-084-240.customers.d1-online.com. [80.187.84.240])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e25416sm780299a12.1.2026.12.09.06.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:34 -0800 (PST)
From: Alexander Mikhalitsyn <alex@amutable.com>
To: brauner@kernel.org
Cc: josef@toxicpanda.com,
	stgraber@stgraber.org,
	linux-fsdevel@vger.kernel.org,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Seth Forshee <sforshee@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Serge Hallyn <serge@hallyn.com>,
	Natasha Klaus <natalie.klaus@runtimeverification.com>,
	"Eric W. Biederman" <ebiederm@xmission.com>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 1/3] ipc: refuse IDs unmapped in the IPC namespace's user namespace
Date: Wed,  9 Dec 2026 15:52:01 +0100
Message-ID: <20261209145227.114323-2-alex@amutable.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209145227.114323-1-alex@amutable.com>
References: <20261209145227.114323-1-alex@amutable.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A task in an IPC namespace whose user namespace does not own it can
create SysV objects there, or IPC_SET them, with ids the owning user
namespace does not map. Its root then sees them as overflowuid.

Fail with -EOVERFLOW instead, as the VFS does for inodes and as mqueue
already does.

Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Manfred Spraul <manfred@colorfullife.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>
Signed-off-by: Alexander Mikhalitsyn <alex@amutable.com>
---
 ipc/msg.c  |  2 +-
 ipc/sem.c  |  2 +-
 ipc/shm.c  |  2 +-
 ipc/util.c | 35 ++++++++++++++++++++++++++++-------
 ipc/util.h |  3 ++-
 5 files changed, 33 insertions(+), 11 deletions(-)

diff --git a/ipc/msg.c b/ipc/msg.c
index 4630645d37bf..a13085e56815 100644
--- a/ipc/msg.c
+++ b/ipc/msg.c
@@ -441,7 +441,7 @@ static int msgctl_down(struct ipc_namespace *ns, int msqid, int cmd,
 		}
 
 		ipc_lock_object(&msq->q_perm);
-		err = ipc_update_perm(perm, ipcp);
+		err = ipc_update_perm(ns, perm, ipcp);
 		if (err)
 			goto out_unlock0;
 
diff --git a/ipc/sem.c b/ipc/sem.c
index b16a877911e9..985e8fb4448d 100644
--- a/ipc/sem.c
+++ b/ipc/sem.c
@@ -1627,7 +1627,7 @@ static int semctl_down(struct ipc_namespace *ns, int semid,
 		goto out_up;
 	case IPC_SET:
 		sem_lock(sma, NULL, -1);
-		err = ipc_update_perm(&semid64->sem_perm, ipcp);
+		err = ipc_update_perm(ns, &semid64->sem_perm, ipcp);
 		if (err)
 			goto out_unlock0;
 		sma->sem_ctime = ktime_get_real_seconds();
diff --git a/ipc/shm.c b/ipc/shm.c
index 83ac223352ba..471f569a1bfd 100644
--- a/ipc/shm.c
+++ b/ipc/shm.c
@@ -1006,7 +1006,7 @@ static int shmctl_down(struct ipc_namespace *ns, int shmid, int cmd,
 		goto out_up;
 	case IPC_SET:
 		ipc_lock_object(&shp->shm_perm);
-		err = ipc_update_perm(&shmid64->shm_perm, ipcp);
+		err = ipc_update_perm(ns, &shmid64->shm_perm, ipcp);
 		if (err)
 			goto out_unlock0;
 		shp->shm_ctim = ktime_get_real_seconds();
diff --git a/ipc/util.c b/ipc/util.c
index 1737d776bc08..3dc83e46411d 100644
--- a/ipc/util.c
+++ b/ipc/util.c
@@ -332,18 +332,31 @@ int ipc_addid(struct ipc_ids *ids, struct kern_ipc_perm *new, int limit)
  * @ids: ipc identifier set
  * @ops: the actual creation routine to call
  * @params: its parameters
+ * @locked: whether the caller holds ids->rwsem as a writer already
  *
  * This routine is called by sys_msgget, sys_semget() and sys_shmget()
- * when the key is IPC_PRIVATE.
+ * when the key is IPC_PRIVATE, and by ipcget_public() when the key is not
+ * used yet.
+ *
+ * The object gets the caller's euid and egid as its owner and creator.
+ * Like a filesystem does for a new inode (fsuidgid_has_mapping()), only
+ * allow that if they are mapped in the user namespace that owns @ns.
  */
 static int ipcget_new(struct ipc_namespace *ns, struct ipc_ids *ids,
-		const struct ipc_ops *ops, struct ipc_params *params)
+		      const struct ipc_ops *ops, struct ipc_params *params,
+		      bool locked)
 {
 	int err;
 
-	down_write(&ids->rwsem);
+	if (!kuid_has_mapping(ns->user_ns, current_euid()) ||
+	    !kgid_has_mapping(ns->user_ns, current_egid()))
+		return -EOVERFLOW;
+
+	if (!locked)
+		down_write(&ids->rwsem);
 	err = ops->getnew(ns, params);
-	up_write(&ids->rwsem);
+	if (!locked)
+		up_write(&ids->rwsem);
 	return err;
 }
 
@@ -412,7 +425,7 @@ static int ipcget_public(struct ipc_namespace *ns, struct ipc_ids *ids,
 		if (!(flg & IPC_CREAT))
 			err = -ENOENT;
 		else
-			err = ops->getnew(ns, params);
+			err = ipcget_new(ns, ids, ops, params, true);
 	} else {
 		/* ipc object has been locked by ipc_findkey() */
 
@@ -671,22 +684,30 @@ int ipcget(struct ipc_namespace *ns, struct ipc_ids *ids,
 			const struct ipc_ops *ops, struct ipc_params *params)
 {
 	if (params->key == IPC_PRIVATE)
-		return ipcget_new(ns, ids, ops, params);
+		return ipcget_new(ns, ids, ops, params, false);
 	else
 		return ipcget_public(ns, ids, ops, params);
 }
 
 /**
  * ipc_update_perm - update the permissions of an ipc object
+ * @ns:  the ipc namespace of the object.
  * @in:  the permission given as input.
  * @out: the permission of the ipc to set.
+ *
+ * As with chown() on a filesystem, the new owner and group must be mapped
+ * in the user namespace that owns @ns.
  */
-int ipc_update_perm(struct ipc64_perm *in, struct kern_ipc_perm *out)
+int ipc_update_perm(struct ipc_namespace *ns, struct ipc64_perm *in,
+		    struct kern_ipc_perm *out)
 {
 	kuid_t uid = make_kuid(current_user_ns(), in->uid);
 	kgid_t gid = make_kgid(current_user_ns(), in->gid);
 	if (!uid_valid(uid) || !gid_valid(gid))
 		return -EINVAL;
+	if (!kuid_has_mapping(ns->user_ns, uid) ||
+	    !kgid_has_mapping(ns->user_ns, gid))
+		return -EOVERFLOW;
 
 	out->uid = uid;
 	out->gid = gid;
diff --git a/ipc/util.h b/ipc/util.h
index a55d6cebe6d3..38d82b2468fd 100644
--- a/ipc/util.h
+++ b/ipc/util.h
@@ -177,7 +177,8 @@ struct kern_ipc_perm *ipc_obtain_object_idr(struct ipc_ids *ids, int id);
 
 void kernel_to_ipc64_perm(struct kern_ipc_perm *in, struct ipc64_perm *out);
 void ipc64_perm_to_ipc_perm(struct ipc64_perm *in, struct ipc_perm *out);
-int ipc_update_perm(struct ipc64_perm *in, struct kern_ipc_perm *out);
+int ipc_update_perm(struct ipc_namespace *ns, struct ipc64_perm *in,
+		    struct kern_ipc_perm *out);
 struct kern_ipc_perm *ipcctl_obtain_check(struct ipc_namespace *ns,
 					     struct ipc_ids *ids, int id, int cmd,
 					     struct ipc64_perm *perm, int extra_perm);
-- 
2.47.3

