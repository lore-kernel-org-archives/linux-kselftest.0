Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797915140;
	b=xapB936s26eCj+bkxvjRfHcDceC4ojz8MwDyabSV2Ovn9daTHwlOZG5n8aAWZXdt2cze
	 uEK/CauzWR6TrNN+gO7nt34PNOz6UYSsi2gPFaOZVp2LRgwT1U2P5W+kQGvcoapddGrAr
	 R0+g3GxyYIG0BgV6Km3S/SQhmyhIjE+kmSr+ejrrBHnglV/Ry/IwbJBzNk6t1KiVf0OPe
	 b7QZkRrvHEiGSqZW9HtbTU6OnXsxSTwI45XqebuQgppUkkvKLZel0XWO2jHm69OQfLyjE
	 Swc6AIlCWj7ZpMqr1oza/JY/KCmziAvFY5Ts+A6fqbmr7nToWyUb1LEEKl5ZRKdytiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915140;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Ck2cgfMYBC3nNxN5b7CcgG7P3f44k/jjfNLjYUUv87E=;
	b=QXH5zI7tvFo+Ho5zAeXO15tjknwTo3D+LcZmZNAOEoU/RppFt+gbAuo/3IOYIHZ4mDSo
	 GYKcqbzQQ4Q/9lzS6owy/TH6m7XjHbAY5rZFpqAvVueTApQ0yxBYyiYws20SO5ONLvirJ
	 3eL4JxuOX/kunl7k7fHssRK9H8szGlKODUx/96RyM+zacbOqiBu9Zs/d1htGR4Piux7Ux
	 4CFKoCl8BTpwYGPuays4leWP4ntovrT+0ovf+vY5nj6dtpOxzxzPx00LBDOMV6Rt0pdGm
	 j3PmvS0R+qm0hph2AQLW3gnpnK1sw+3K8gpXi2oToCDfA/tXt2rbbocbYD7aiTuoXLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=jHYuS427;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F824606A684;
	Tue, 22 Dec 2026 04:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F824606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=jHYuS427
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Ck2cgfMYBC3nNxN5b7CcgG7P3f44k/jjfNLjYUUv87E=;
	b=jHYuS427ZK37aVVKUNpevgRq8k7zl7fF+lToGcO4W6P19g7RmDEH4QcDcy5biyygr+RoBmJn3
	/pr2UARu+akRUsT9MjH6Wy0Wtq8C4DT1H7L2/z1c0NkJwZRJr6XiJojHqHkXowu0wRNOA5w509G
	PV+cqrv4QiQWlQqLSM9fG20=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jtjPN2D0hz1T4KY;
	Tue, 22 Dec 2026 12:50:48 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 781B240538;
	Tue, 22 Dec 2026 12:52:16 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 12:52:15 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>, Pasha Tatashin
	<tatashin@kernel.org>
Subject: [PATCH v5 1/2] mm/memfd: reject seal additions while the mapping is frozen
Date: Tue, 22 Dec 2026 12:50:04 +0800
Message-ID: <20261222045005.1049317-2-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222045005.1049317-1-longwei27@huawei.com>
References: <20261222045005.1049317-1-longwei27@huawei.com>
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
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemo200009.china.huawei.com (7.202.195.26)

memfd_luo_preserve() snapshots file seals at preserve time, so a seal
added afterward is silently lost across kexec. Unlike ftruncate(),
fallocate(), and writes past EOF (already blocked by
SHMEM_F_MAPPING_FROZEN), adding seals is not yet rejected.

Add shmem_is_mapping_frozen() and return -EBUSY from memfd_add_seals()
when adding new seal bits to a frozen shmem mapping (between preserve
and unpreserve, and between retrieve and finish).

Fixes: 8a552d68a86e ("mm: memfd_luo: preserve file seals")
Signed-off-by: Long Wei <longwei27@huawei.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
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
index 05088ab210ba..3b5a33afa290 100644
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
@@ -292,6 +300,11 @@ int memfd_add_seals(struct file *file, unsigned int seals)
 		goto unlock;
 	}
 
+	if ((seals & ~(*file_seals)) && memfd_file_is_frozen(file)) {
+		error = -EBUSY;
+		goto unlock;
+	}
+
 	/*
 	 * SEAL_EXEC implies SEAL_WRITE, making W^X from the start.
 	 */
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

