Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541129;
	b=Ct/pXgjPibmtoVZIWvQLIl51g5NllVsVr87XLRRlx7VLMVPhJYF8Y6H5pHiMYjXYuEo5
	 PJng4nSewCygii9QYyEsEjr2NOubLTiZnVlSS+BeJUkFPEMq+MmcmlN4V6AUwozoYvYNk
	 5Xf+IJlpZRfyruDjT1cjcp5ZySi7Jjp4CeKv5s+3JzPGbXzP2vx3obSmRmfu1DUiladoe
	 sQaNnXreNURe028Zk+7hO0JO6H+NFgXC7VedKm+QhuJdoOsE4VqYhUFPUPhtsnyrWpp+0
	 DSvAKjdrZXFvKB6H82nybC3Fb0drlJYAgNVFMRYm0hso4CBOy7FD9+H45EGNs95AM8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6DkfxdlswOWUs16FICJhr5vVCIEwgTc+WHJgR9gGUbo=;
	b=OrrYsnH7zpxq8t2iezcWrzeJPm86I2ByPg3ZVBIMrvSZ05dTQYCc+8WnSTCLP5C9s0cr
	 HmO3ZN1XYuMb5RW7kbXX+6M2p7L9+QSStmM6fDbW00oBnKvlFOPjPx2bpiSq2bcGCS6Sy
	 Jcl6O7E8qv48ph+NiAyuliFFwxJbKGJakj43HYfxtp5pmQPikgnKdDXl0IFjVL0dKGLkc
	 njdFOq51ZLQu50Xs6K7+FAKLUT4ag+qHetPvwxVfxXr4uDr0pBCScRepIGkDFLTTPoG0L
	 s4+ybisdor+M2zCnl/n4Yfb+GYK/SkRcW9uTMmYJKOylfamEYKvbSLr6xAYfGVws5vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xqNtDthH;
	arc=none smtp.remote-ip=74.125.224.134
Received: from mail-yx2-f6.google.com (mail-yx2-f6.google.com [74.125.224.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FAD606A32C
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 20:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79FAD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xqNtDthH
Received: by mail-yx2-f6.google.com with SMTP id 956f58d0204a3-67a1a96329cso370488d50.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 12:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541128; x=1798145928; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6DkfxdlswOWUs16FICJhr5vVCIEwgTc+WHJgR9gGUbo=;
        b=xqNtDthHrYxNuzMuLs+0cDG+Cpe6gwbVd1RPjX+nK+jQeKckQL4o/RMkiAjjM+kWbh
         NFAaXQpX8v/VZmWrUGNld4hVpiVZ4PIF1+YPUbBJmcKGhJQ4qctyRhOJBacdyUwnErIw
         l+QW11PUNdVocE1jTqu4TksV5XbZ3N+49ss/28PE8URd7pKNKEFJI3JqM95ndepjVB1O
         wh5qICwKaoMh3i9KrhK4gb5FWXwX7+aUsu6tmZvVutjt8e85n/nrvILexj409C2rl8ew
         P4102UPUmfDl19FE5vbj0Ttzs7PN1k0DzikcDCtuvH9m+Lw2cBFbTLGh4Nz8qYpnAFw2
         H2pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541128; x=1798145928;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6DkfxdlswOWUs16FICJhr5vVCIEwgTc+WHJgR9gGUbo=;
        b=2O+tM9RijnTpifGLjPOu56CVdiEPzdRlX1RDubtpZcdxdEJQm13qLXa23Ujne+60HJ
         OXbgvV8TX3V6Pl5+Ewh1B/K64ZtUiPYO6O9kuOwMUyHAFTF8Vjx6Q1DDjtc8OJ2r+52M
         E2x88ihvrx3IYZQyJk2ARYUC+uTMX1Mlhf/L21zoLFUFo9kFOaqFXcMG2+XVu8VZEIma
         9NHxvZwtPBj3sUovAoWG0WkQihc+/iKfWRVNh6KDRjLdFSq8Z/9wbLYCausNj0+7OeCD
         RgxKCEHrwaxd8htt46uohzu51gZuoN9i4xku3agGpM+eQTvXPFDizarSQGN6kC/IsX52
         vu5w==
X-Forwarded-Encrypted: i=1; AL+hErHQE/nqvEyEZILTQzFf+ZVeUCSZVzny58eQo6LUQLk1DCET1KLgb6Lr6pzPA2dJoAZtundyiQFFJqkMWwnAb7M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTSZg/LRnTQmQ/OCaNiNnwgq+67SWYPsWLCOlcDUwFIf4qYH25
	ceL4+iDRiF9vADW0sCh8kSiUbC4a2+4VRBkFk42t4qwGvuMSQO/fjQY=
X-Gm-Gg: AZFdTZdvtj/AAqCjL15h06zc0SRch+MdRAwQq+A4/mz68m4VzuKhNb31thvBNtGr9MI
	gmHFHTzhI5wSpqWwzOBO10ca/Y7VSgFwxSphlz/p+uy816BmW+W02GwBTAzbKyy7YOenBEY5ooQ
	17p1zOi8QbRnzyY/XbDSl691AzuLp7Z6X8nJrRMBxgSKYgRkaCXR1RL3zlyyP6PLlrCl8lZvU4U
	YdwjIhWbxbyPODCSSTpdzppOUUDreWqUR0uRvUGUQ4RfCMBsM92Zz9SoQuCC+ZykqG7c/lARWzr
	n3OByDInF/kVia4627MJys+vqibRANACyG8yjQ5ErEA7Enfa8+t6VYKM8/xepmNcThSmg0KOSFf
	QXlaxRExN9ptxDkQcfFD3Z0m1hJpJztmsCsqIZBI62PK3Yd+HFjX+DxxuC1djfbzFBxd/wvDHGe
	dg7tjgwQDCszkEfV65GpB4EQBCHp5wIRLFfXviaKwGCGwIWEJhlOwFS6DDDRqsadj+INiZokLn9
	EWHjpVrgmfA0DXOdAdGkG7VHQGJioUB7tcNmttwJxkwK/aTncZG3SbegDIJ88rLvTkx560U48X5
	kKlrrw4vFgfRToKteEYBIwhGi0uWP9tKIpEMXMgGWRWcE0oVALT3jFeCYmfnXHqBm+Wdq/bYBT+
	dSQnzyVNkkO/ZK5yFBQ==
X-Received: by 2002:a05:690e:1c09:b0:680:a2b9:521 with SMTP id 956f58d0204a3-680bd5ba6c9mr1102220d50.60.1797541128345;
        Thu, 17 Dec 2026 12:58:48 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680a76a7dcesm2435802d50.23.2026.12.17.12.58.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:58:47 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH 1/4] mm/damon: expose busy report submission count
Date: Thu, 17 Dec 2026 12:58:42 -0800
Message-ID: <20261217205845.42772-2-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217205845.42772-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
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

Report producers receive -EBUSY if the global report queue is locked,
but users cannot inspect how often this occurs.  Successful submissions
can also overwrite older reports; that is a different condition.

Count busy submissions and expose the global count through the
owner-read-only (0400) reports/nr_dropped sysfs file, matching adjacent
DAMON admin stat files.  Document the file in the DAMON sysfs ABI and
usage guide and verify its existence and mode in the sysfs selftest.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 Documentation/ABI/testing/sysfs-kernel-mm-damon | 10 ++++++++++
 Documentation/admin-guide/mm/damon/usage.rst    | 13 +++++++++++++
 include/linux/damon.h                           |  1 +
 mm/damon/core.c                                 | 16 +++++++++++++++-
 mm/damon/sysfs.c                                | 10 ++++++++++
 tools/testing/selftests/damon/sysfs.sh          |  1 +
 6 files changed, 50 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentation/ABI/testing/sysfs-kernel-mm-damon
index 125b615e32ec..1996310df3a5 100644
--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
+++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -745,3 +745,13 @@ Description:	Writing an integer to and reading from this file sets and gets
 		the end address of the report to manually generate and submit,
 		depending on the type of the report producer.  Note that the
 		end address is exclusive.
+
+What:		/sys/kernel/mm/damon/admin/reports/nr_dropped
+Date:		Dec 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	Reading returns the number of report submissions rejected with
+		-EBUSY because the global report queue was locked.  The counter
+		is global, starts at zero at boot, and wraps at ULONG_MAX.
+		It excludes reports overwritten by later successful submissions
+		and invalid submissions rejected with -EINVAL.  It is
+		owner-read-only (mode 0400).
diff --git a/Documentation/admin-guide/mm/damon/usage.rst b/Documentation/admin-guide/mm/damon/usage.rst
index 9312db5973ae..ea4aa0c65fed 100644
--- a/Documentation/admin-guide/mm/damon/usage.rst
+++ b/Documentation/admin-guide/mm/damon/usage.rst
@@ -740,6 +740,19 @@ Please note that it's highly recommended to use user space tools like `damo
 <https://github.com/damonitor/damo>`_ rather than manually reading and writing
 the files as above.  Above is only for an example.
 
+.. _damon_usage_sysfs_reports:
+
+reports/
+--------
+
+Under the ``admin/`` directory, ``reports/`` directory exists.  In this
+directory, ``nr_dropped`` file and ``producers/`` directory exist.
+
+Reading ``nr_dropped`` returns the number of report submissions rejected with
+``-EBUSY`` because the global report queue was locked.  It is owner-read-only
+and excludes both reports overwritten by later successful submissions and
+invalid submissions rejected with ``-EINVAL``.
+
 .. _damon_usage_sysfs_reports_producers:
 
 reports/producers/
diff --git a/include/linux/damon.h b/include/linux/damon.h
index 99ae4a05ee05..c44562f356ce 100644
--- a/include/linux/damon.h
+++ b/include/linux/damon.h
@@ -1203,6 +1203,7 @@ int damon_call(struct damon_ctx *ctx, struct damon_call_control *control);
 int damos_walk(struct damon_ctx *ctx, struct damos_walk_control *control);
 
 int damon_submit_report(struct damon_report *report);
+unsigned long damon_report_drops_count(void);
 bool damon_report_exist(enum damon_report_type report_type,
 		struct damon_addr_range *addr_range,
 		unsigned long jiffies_old);
diff --git a/mm/damon/core.c b/mm/damon/core.c
index 9995df4d9a61..a80fd1425d94 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2348,6 +2348,7 @@ int damos_walk(struct damon_ctx *ctx, struct damos_walk_control *control)
  * struct damon_report_queue - &struct damon_report queue.
  *
  * @lock:	Represent if this queue is being used by someone.
+ * @drops:	Number of submissions rejected because the queue was busy.
  * @tail:	Tail of the queue.
  * @size:	Size of the queue.
  * @nr_reports:	Number of reports stored in the queue.
@@ -2355,6 +2356,7 @@ int damos_walk(struct damon_ctx *ctx, struct damos_walk_control *control)
  */
 struct damon_report_queue {
 	atomic_t lock;
+	atomic_long_t drops;
 	unsigned int tail;
 	unsigned int size;
 	unsigned int nr_reports;
@@ -2379,8 +2381,10 @@ int damon_submit_report(struct damon_report *report)
 	queue = &damon_report_queue;
 	report->jiffies = jiffies;
 	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
-	if (lock_old_val)
+	if (lock_old_val) {
+		atomic_long_inc(&queue->drops);
 		return -EBUSY;
+	}
 
 	if (queue->tail == queue->size)
 		queue->tail = 0;
@@ -2393,6 +2397,16 @@ int damon_submit_report(struct damon_report *report)
 	return 0;
 }
 
+/**
+ * damon_report_drops_count() - Read the number of busy report submissions.
+ *
+ * Return: Number of submissions rejected with -EBUSY since boot.
+ */
+unsigned long damon_report_drops_count(void)
+{
+	return (unsigned long)atomic_long_read(&damon_report_queue.drops);
+}
+
 /**
  * damon_report_exist() - Find if a report of a given condition exists.
  *
diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index 2273b9645d5b..81a8cebd3750 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -3398,7 +3398,17 @@ static void damon_sysfs_reports_release(struct kobject *kobj)
 	kfree(container_of(kobj, struct damon_sysfs_reports, kobj));
 }
 
+static ssize_t nr_dropped_show(struct kobject *kobj,
+			       struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%lu\n", damon_report_drops_count());
+}
+
+static struct kobj_attribute damon_sysfs_reports_nr_dropped_attr =
+		__ATTR_RO_MODE(nr_dropped, 0400);
+
 static struct attribute *damon_sysfs_reports_attrs[] = {
+	&damon_sysfs_reports_nr_dropped_attr.attr,
 	NULL,
 };
 ATTRIBUTE_GROUPS(damon_sysfs_reports);
diff --git a/tools/testing/selftests/damon/sysfs.sh b/tools/testing/selftests/damon/sysfs.sh
index 577953ee4e63..8a090b73c4e1 100755
--- a/tools/testing/selftests/damon/sysfs.sh
+++ b/tools/testing/selftests/damon/sysfs.sh
@@ -558,6 +558,7 @@ test_reports()
 {
 	reports_dir=$1
 	ensure_dir "$reports_dir" "exist"
+	ensure_file "$reports_dir/nr_dropped" "exist" "400"
 	test_producers "$reports_dir/producers"
 }
 

base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.56.1

