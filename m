Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327932;
	b=H2XfDOFCxkaPdpa1zp2QmLGFXpcHSL1Bm0xQa+kwky4s6ScsicX0Evil8lECImmE/u54
	 h99W/YQuRcJTfYBomfsYO20b/8c+9Su/VquRqWlAyl9F8YKEH+fgqIAIJKPNx0HvFP8AW
	 lTXLvGEwvcz+dd1QU5HTSuFoSP6PmcUGHbztPE4RNkxMC05G0bljW8N7ch9lki7qGy4Dd
	 +lrXZpfptmCfp/r4ERGJBQzDWs9+7WPayUkLA7H4QBvkOZtKhZ1Z13tVPSz08RvGssOOA
	 mwHf3oM51b/OrWchh1wX2LMkJR1t6ATRVcqQnb/LaLnO9DQOkIqENowH0HrxBPl76dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w9vvjx0OjpMe5bc6rB1sYQurwJJxH2evOlpzVmWM8Ms=;
	b=29XafOjzgmxU8F1ftnJ6BHT5mXnanQ1wY1IkIv6P7itSnDpjGJ9Pi+eoSvY5PP+4O6Rw
	 aW2SjI1Wgia+yDrPzFLmwO4BUoxvli5IF1yCqSzDaPHDvqUNkCcIR94+N2tcabOQYefOq
	 UhEdm42CUDhFw2seFxO/ftBFAdCh/t9oz+ZBUIRv2tQhJWz/iFKraS9jDMh/oPU/T15pD
	 W1csPhVIryRKRrhsFpICGW5Y2DwKo7KVL+UexCx4NwuHgiSF7rZzOdFW38LcF7ctsReI3
	 T8yURUdn50j6P3Wi/nP36MZV5q5D5klinomIhZnGNGhhoDg1ZVNwZYCVHx/W1Y0w9AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPXB8vWe;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824CC606A69E
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 19:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 824CC606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPXB8vWe
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so310829c88.1
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 11:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796327932; x=1796932732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w9vvjx0OjpMe5bc6rB1sYQurwJJxH2evOlpzVmWM8Ms=;
        b=oPXB8vWe7ooKZwSPqvSGkpNgikNC9hAtl2a7rOehUDAFxtQ+gpzaCHRTlyHEzbxx+z
         R4g3TNtT/0SnA+E7tJKB1KU9/uc0Rfa+lQcx4J1oMSTDk68oatd7J1w6oPGjnuoR/lq5
         T9CRgrztn6/b0ff38+eWpbfqs/NcHR0EYF8L0uI/nAoH5xBkCCWEd3o8x1Tj0zBCPZTh
         vc+mObo5lVFnddn83ZlJMlVBiiddeWdirApOjcn5VjXg/c1L3q/PjfkdbJoUBi9CA3Io
         NVyS+TPJEHUICa4wQ20utn13DneG5xMshBtjYYJqfEAi5X8Rb6aHIHpqHWY4c18206yn
         /ckA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327932; x=1796932732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w9vvjx0OjpMe5bc6rB1sYQurwJJxH2evOlpzVmWM8Ms=;
        b=aK4Q8XCYsgY9qIEcpgO5dxeTW2SWRLq2A0MGGIti5SJS9j557RF5G8fKBlz25RLap+
         5EoAAdqjue5cIugRWTvaapkFWkDk6lE+jkAo5sQm2+xWKDCIzUgzibuHa/PQhln6DgLr
         nTSBdT+mWwqy7vMmVGEXyS4yZVyqKK5Aw2Ez76Tvxe+d5NYCSQCyDVJXAFGGEcHVJSni
         AQmmxTFnemlWkRMeZ4W6phHVzUKmnnPUdKbt/shSeOazklRNsF+pernj4Fbcbu0ZkMuV
         pDmBnFwtreaKlqnVPNWGwfXx9xRvQyW7YgfyMTgpGFBHW+4mlzsG4Om42ACUH7ARgqHQ
         X72A==
X-Forwarded-Encrypted: i=1; AL+hErG8qeftdlUo0EFeC3dhYX6EG0cr/2jBnIJwZwX142Z6hGnNMG6mtyPgb1E8daPpRIAHt9rc13ECqsLORZntvSc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8O9/jiFbCl161472HF/+sEx4o7lQvYduUo8zJ00VzT7P9KzxMw
	5NeS6lXdck7IaenvRP1Bl0MH6qvCJ/524imsEMXkPMGRhyoBcJAx6o1S
X-Gm-Gg: AZFdTZe8OF2E/Tcy3Gq5vTANJhItP2XXzZpA18L6kQjpf3h5wXkVCs1ztzBhVTA2Mey
	7XdLF0jESwqaTOkdyNxgw4YR0BHr5RolmxVEQMuoEXh0v9DdrK+ZnB3wtHSGIwr8T0pvtWyy/Cj
	gO5CwrJGljC4AA/xlHc1Jwijh/gGcIkz4Bx8i1rRAlcfZsTJMrBCVCMlSdBdTgswPfxCIoSVrBQ
	c228v4x+vY5UBdrg0wDGTP2iG4gmExOoJRlvTsew9QtvcPsIGS+cUc6L4wPme3+BGSV6sxSKizU
	erGBiMfjCmoDAXyFH63z3oyU8bbp+y7AcOAmQhVWNjHgZnuh3UBOc2/DgN7YrbD7sPuJ0ip8VX7
	rNn/tgSN6Y5u0Jp99nlctXJd+yjWMTdyByRUCftk5JUDOH6lkV2E0tVb9svvtmVYITtFrzsLETK
	/Zs1698CztOZj8Sj+MRNeOydQZKUQf4fTpWCfHr+yTRYktGw/cRg0oGp/cP36Es3uj03Rqpv1nR
	kuVgQU6LiO3uL543jwJhaw98ZOoYY7xajW+qkKJR0MvhkOc/t/G9hcuaGsCG34aZc+HdZZpV+wv
	7uDPiyhxnzk1t1KHQW6g1F4ZGtPIvDODiARB47SiTOU2fQxUvzkhNRjNNJGxak+Oxw==
X-Received: by 2002:a05:7022:b056:20b0:1b3:ac53:da84 with SMTP id a92af1059eb24-1b5568e371bmr47663789c88.32.1796327931396;
        Thu, 03 Dec 2026 11:58:51 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm327613c88.9.2026.12.03.11.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:50 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Waiman Long <longman@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] cgroup/cpuset: Update the parent when a partition switch adds CPUs
Date: Thu,  3 Dec 2026 19:58:42 +0000
Message-ID: <20261203195843.187930-2-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203195843.187930-1-hang.zhengyang1010@gmail.com>
References: <20261203195843.187930-1-hang.zhengyang1010@gmail.com>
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

When a valid partition is switched between "root" and "isolated",
update_prstate() updates isolated_cpus with the CPUs the partition has
and then calls update_cpumasks_hier(). That recomputes the exclusive
CPUs of the partition with compute_excpus(), which leaves out the
exclusive CPUs of its siblings. If the partition has no
cpuset.cpus.exclusive and a sibling has released exclusive CPUs since
the partition was created, the partition gets them, but they are not
taken from the parent, or from the top cpuset for a remote partition.
update_cpumasks_hier() does that for child partitions, but not for the
cpuset it starts from.

Example on an 8-CPU system:

  cd /sys/fs/cgroup
  echo +cpuset > cgroup.subtree_control
  mkdir A1 B1
  echo 3-4 > A1/cpuset.cpus.exclusive
  echo 2-5 > B1/cpuset.cpus
  echo root > B1/cpuset.cpus.partition	# B1: 2,5, root: 0-1,3-4,6-7
  echo > A1/cpuset.cpus.exclusive	# B1 is still 2,5
  echo isolated > B1/cpuset.cpus.partition

B1 now has CPUs 2-5, the root cpuset still has 0-1,3-4,6-7, and
cpuset.cpus.isolated shows only 2,5. Switching from isolated to root
instead makes two load balancing partitions overlap:

  WARNING: kernel/cgroup/cpuset.c:919 at rebuild_sched_domains_locked+0x4f8/0x890

The same happens when the sibling was a partition root that became a
member or was removed. A remote partition also triggers a warning in
remote_partition_disable() when it becomes a member later.

Take the new CPUs after the new state is set, as update_cpumasks_hier()
does for child partitions: with update_parent_effective_cpumask() for a
local partition and with remote_cpus_update() for a remote one. If the
parent can't give them up, for example because it has tasks and no
other CPUs, the partition becomes invalid.

With this patch, B1 gets CPUs 2-5 in both directions, the root cpuset
keeps 0-1,6-7, and cpuset.cpus.isolated shows 2-5 when B1 is isolated.

Fixes: 2a3602030d80 ("cgroup/cpuset: Don't invalidate sibling partitions on cpuset.cpus conflict")
Cc: stable@vger.kernel.org # v7.0+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 kernel/cgroup/cpuset.c | 41 +++++++++++++++++++++++++++++++----------
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index aa82080dd1fa..bc5b0fa5199b 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1909,11 +1909,11 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
  * update_prstate(). An error code may be returned and the caller will check
  * for error.
  *
- * The partcmd_update command is used by update_cpumasks_hier() with newmask
- * NULL and update_cpumask() with newmask set. The partcmd_invalidate is used
- * by update_cpumask() with NULL newmask. In both cases, the callers won't
- * check for error and so partition_root_state and prs_err will be updated
- * directly.
+ * The partcmd_update command is used by update_cpumasks_hier() and
+ * update_prstate() with newmask NULL and update_cpumask() with newmask set.
+ * The partcmd_invalidate is used by update_cpumask() with NULL newmask. In
+ * both cases, the callers won't check for error and so partition_root_state
+ * and prs_err will be updated directly.
  */
 static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
 					   struct cpumask *newmask,
@@ -2081,6 +2081,7 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
 		 * This can be called from:
 		 * 1) update_cpumasks_hier()
 		 * 2) cpuset_hotplug_update_tasks()
+		 * 3) update_prstate()
 		 *
 		 * Check to see if it can be transitioned from valid to
 		 * invalid partition or vice versa.
@@ -2213,9 +2214,8 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
 	}
 
 	/*
-	 * For partcmd_update without newmask, it is being called from
-	 * cpuset_handle_hotplug(). Update the load balance flag and
-	 * scheduling domain accordingly.
+	 * For partcmd_update without newmask, update the load balance flag
+	 * and scheduling domain accordingly.
 	 */
 	if ((cmd == partcmd_update) && !newmask)
 		update_partition_sd_lb(cs, old_prs);
@@ -3008,8 +3008,9 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 				 ? PRS_ROOT : parent->partition_root_state;
 
 		/*
-		 * A change in load balance state only, no change in cpumasks.
-		 * Need to update isolated_cpus.
+		 * A change in load balance state. Need to update isolated_cpus.
+		 * The cpumasks change only if a sibling has released exclusive
+		 * CPUs, see below.
 		 */
 		if (prstate_housekeeping_conflict(new_prs, parent_prs,
 						  cs->effective_xcpus, NULL))
@@ -3077,6 +3078,26 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 		isolated_cpus_update(new_prs, tmpmask.new_cpus);
 	spin_unlock_irq(&callback_lock);
 
+	/*
+	 * A sibling may have released exclusive CPUs since cs became a
+	 * partition. update_cpumasks_hier() recomputes the effective CPUs of
+	 * cs and would include them, so take them from the parent, or from
+	 * the top cpuset for a remote partition, first. This has to come
+	 * after the new partition state is set so that the new CPUs are
+	 * accounted with it. If the CPUs can't be given, cs becomes invalid.
+	 */
+	if (isolcpus_updated) {
+		if (is_remote_partition(cs)) {
+			compute_excpus(cs, tmpmask.new_cpus);
+			if (!cpumask_equal(cs->effective_xcpus, tmpmask.new_cpus))
+				remote_cpus_update(cs, NULL, tmpmask.new_cpus,
+						   &tmpmask);
+		} else {
+			update_parent_effective_cpumask(cs, partcmd_update,
+							NULL, &tmpmask);
+		}
+	}
+
 	/* Force update if partition is disabled & update effective_xcpus */
 	update_cpumasks_hier(cs, &tmpmask, disable_partition);
 
-- 
2.53.0

