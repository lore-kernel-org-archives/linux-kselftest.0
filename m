Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507684;
	b=RdZka6qfORmZqC9xp6QDicI3wJduryDWlLkbWRspPTQyy5ZO3oxFhJvqKDWSibR0VBP7
	 fS8xT/6g0Hb+79EtOTF5V77iF3IZfi6Ksuej03je5mPQnoW89x6Iu8It0ex6QWe5MCaY/
	 8PR0nDBZ77kc1w44Un9PytaSZdPUIDfb3HdUdYWdf2nB6BzyXU/HaLqYOXfsVDGzDrqOw
	 QYQWphmNM3vQpKBEtlQLyaCrb+d2UX1eH3A4b3QHzHQ7cyQWqIaLdsSSALXf9f2auy5sO
	 0rjWRrNNqGJnxg8OEZWCb8ueiiiNDePkS+U27bqOZlL9xlzOBOCY1BPeFQJRerTCaJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507684;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=OmBwxXNCW2+1MBF9y4iZ2FTXdecnevU+sQGmkdVZAl0=;
	b=eped++bYPQ9mheBP7q5BuhKsNWd3C10wBAaeZQRBAqSFw/WnCY+u7C0CR6rIEZ1e5Rvf
	 P3Sj6hoCqZrUaKI1EgvF7DeBZRMLSGg/iYoSjzyK9eUQ+Zf6SNFofh74jjEC13AF5udYL
	 es4iOkctbN6lsHB29BWLWyR8mzYVg0InVR4/psd4cKVRIgTJnFtiSWPgp5OVqn/sE/IZN
	 oxlhNayfiaDrhr+6hbhvbbIBu3Lln0c6a0zGqKewuybemLaWBXQl3sKnHFz+xKqDDch9H
	 9H4LfHlHtOAPM2TtM9ime9ipD5q0QR2DOMd32DQGM03RjjSxR7KAvW8c44BDmv/fswA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=y9Qu8pTL;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0082606A31D;
	Thu, 17 Dec 2026 11:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0082606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=y9Qu8pTL
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=OmBwxXNCW2+1MBF9y4iZ2FTXdecnevU+sQGmkdVZAl0=;
	b=y9Qu8pTLzLJuN1DCHcUoptiNKDxGPXi1L1eWHqeGVlddAjo+YF8IRytesXDpg6WP19YeAWBW+
	2hu0MtrNaV7gX5wL6b7XFSLRlEF98VeNE7F5F26NRbQHckN+uRGpOpYtCG9jxnRzmJ6OT49EXza
	8VG+q68zyUgS6ocCntzU+mM=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jqpjX123DzKm79;
	Thu, 17 Dec 2026 19:39:44 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 8C5F240580;
	Thu, 17 Dec 2026 19:41:18 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 19:41:17 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>
Subject: [PATCH v3 1/2] mm/memfd: reject seal additions while the mapping is frozen
Date: Thu, 17 Dec 2026 19:38:19 +0800
Message-ID: <20261217113820.220143-2-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217113820.220143-1-longwei27@huawei.com>
References: <20261217113820.220143-1-longwei27@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo200009.china.huawei.com (7.202.195.26)

A seal added to a memfd after the memfd was preserved with a
liveupdate session is accepted without any error, but the seal is
silently gone once the kexec handover is over: the retrieved memfd
no longer has it.

memfd_luo_preserve() snapshots the file seals into the serialized
state, but userspace may keep operating on the memfd until the
handover, so the preserve-time snapshot can diverge from the file:
seals can be added at any point in the window between preserve()
and kexec.  Operations that SHMEM_F_MAPPING_FROZEN already rejects
(ftruncate, fallocate, writes past the end of the file) cannot
diverge from the snapshot in the first place; the seal set is the
one preserved property with a change path still open.

Reject the change at the source instead of resampling the seals at
freeze time: memfd_add_seals() now fails with -EBUSY whenever the
shmem mapping is frozen, i.e. from preserve() until unpreserve(),
and after retrieve() until finish().  -EBUSY rather than -EPERM,
because the condition is temporary: it goes away once the live
update is cancelled or completes, or the session is finished.

In-range content writes are unaffected: the folios are preserved
in place, so writes to them still carry over naturally.

Fixes: 8a552d68a86e ("mm: memfd_luo: preserve file seals")
Signed-off-by: Long Wei <longwei27@huawei.com>
---
 include/linux/shmem_fs.h |  6 ++++++
 mm/memfd.c               | 13 +++++++++++++
 mm/memfd_luo.c           |  5 +----
 3 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/include/linux/shmem_fs.h b/include/linux/shmem_fs.h
index f89b4b151133..ecc319766a3c 100644
--- a/include/linux/shmem_fs.h
+++ b/include/linux/shmem_fs.h
@@ -208,6 +208,12 @@ static inline void shmem_freeze(struct inode *inode, bool freeze)
 		SHMEM_I(inode)->flags &= ~SHMEM_F_MAPPING_FROZEN;
 }
 
+/* Must be called with inode lock taken exclusive. */
+static inline bool shmem_is_mapping_frozen(struct inode *inode)
+{
+	return SHMEM_I(inode)->flags & SHMEM_F_MAPPING_FROZEN;
+}
+
 /*
  * If fallocate(FALLOC_FL_KEEP_SIZE) has been used, there may be pages
  * beyond i_size's notion of EOF, which fallocate has committed to reserving:
diff --git a/mm/memfd.c b/mm/memfd.c
index 05088ab210ba..ab0731967a42 100644
--- a/mm/memfd.c
+++ b/mm/memfd.c
@@ -229,6 +229,14 @@ static unsigned int *memfd_file_seals_ptr(struct file *file)
 	return NULL;
 }
 
+static bool memfd_file_is_frozen(struct file *file)
+{
+	if (!shmem_file(file))
+		return false;
+
+	return shmem_is_mapping_frozen(file_inode(file));
+}
+
 #define F_ALL_SEALS (F_SEAL_SEAL | \
 		     F_SEAL_EXEC | \
 		     F_SEAL_SHRINK | \
@@ -281,6 +289,11 @@ int memfd_add_seals(struct file *file, unsigned int seals)
 
 	inode_lock(inode);
 
+	if (memfd_file_is_frozen(file)) {
+		error = -EBUSY;
+		goto unlock;
+	}
+
 	file_seals = memfd_file_seals_ptr(file);
 	if (!file_seals) {
 		error = -EINVAL;
diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index b8b995f65e8c..277582211aab 100644
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -63,10 +63,7 @@
  * ``ftruncate()`` and writes past the end of the file fail. ``fallocate()``
  * fails in all modes.
  *
- * Adding ``F_SEAL_WRITE`` also fails with ``-EBUSY`` while the memfd is
- * preserved, and after it is retrieved until the session is finished.
- * memfd_luo holds an extra reference on the memfd's folios, which the seal
- * treats as outstanding pins.
+ * Adding seals also fails with ``-EBUSY`` during that interval.
  *
  * Non-Preserved Properties
  * ========================
-- 
2.43.0

