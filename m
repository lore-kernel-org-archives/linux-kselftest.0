Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751600;
	b=biC4n+F1gHyZDUmkxNyAGGFo6xpBRsGLvn7Sn/IbvtdnFMMJEdZ+Muc8X5fQqOKfU1du
	 VrCFBuU6YEbavPLYSE7HgKl7AFrYyFnIAGmVuwbSVU9U6aiXQxZsBW/Nj1GJ2kEIM3tXx
	 amJPrM0+CHGTmQDnKS6qGBryk/q2CYvpOdFVgO07lCBXO5sdBF+OmESnyJ2IkK5TuHxl5
	 wELkkftLTnr6c2ewxRmARZp2w5hf0QS2Kbp/U+tX1FyXzAbdS8ua+VABrmzS4XRGXr/l7
	 PZ/1rZb7WSetuZpHI4hrks/TqYG0O99mVmIJ6CHjoNB/q4p7rdUzaGHWPWGKl/+Lzvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LgeJym42kV79/ZxDCm1kZDuxjJ+LbT6rz1BHGkaHlIc=;
	b=vc59HCTrLINwBcRgXowU2N1utEWt64jlCByko0xmFUBhiM697qWr8XA8OELfP5jHuqeC
	 agosRs50BfILxfIPcYI2JWGyO9SZQVhzsVdGIoEh+UndTPmi8exAGqheu1slPlwdXDEWt
	 HKW6hhlSEzWsO1RBfaYpwaA10+0IG44/0y4+0zxAeUAM4dj2Bf0JUbtjGKrd9qUOiYWGX
	 ePclybuVYJ4U76LoM+isocG7CHjCL/vublhXsr/LvDrooKzxZhl/NcISAOmUSCqko0vyv
	 yOdwSUn2nC0rH13iYBPsqM0gOd5oafv9FYKEDu5jUVGLEO64NPU2Wa+OfXHcc9bSsqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZj7A8tg;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDF6606A31D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 17:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFDF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZj7A8tg
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso10358185e9.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 09:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751598; x=1797356398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LgeJym42kV79/ZxDCm1kZDuxjJ+LbT6rz1BHGkaHlIc=;
        b=XZj7A8tgSTnQrzw4ymsJ+O7jWpmEA+qcoep1EletDGeuxCl5cI5uwO1ibsv4QqEL+D
         PRRgFcPzPCpA64S4nWC1atknJGpyzTRwkoEdp0I9oCkj7VbewCF469bkVFAxxoKZwZZh
         QOgHfAytnwWAAoLBYOsqxNf9pEQ7qekNyvqTmF7EvsbpMUEvRLZgHOSS6S55+ZYmCgXg
         pav+3GA8sd8uCooXIjnQEXhy9FfS79nhxL/Tzu3yMK3JYBFuZz5LFfrltBHx3NzLaWcX
         OD6sjzhGkNkdhSA/6TKdBxAjJUAat8tyHL/sbddmAFjrMmCDkkjKfxhaDITnJPBNIg2L
         AejQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751598; x=1797356398;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LgeJym42kV79/ZxDCm1kZDuxjJ+LbT6rz1BHGkaHlIc=;
        b=wkaBfXzELLaVdIdFrovGXUCUkgayjDr7MaJ9PbSmVxGrMhKUhcALQ5L2YLUdlUI3r6
         VFzt8pBsLUca2rzJVuB76o1M9hGXg/z07beECRnkmVAvtfYSodQ/O3QrSCtvK0djUwSo
         JcuJG8tpQEaTIr/87fMGb8PflU2BnJcZLx1H+jdXgszsiuMsZhvtxaXQiO0/6zdExlzT
         hekxJAX4SSGPjE1fZd6EAq/vVttc1DB8DgBa1U66XnTt8xyOBDCHbaSNcdBzeVc4ljqj
         sAz0tpkGripMAbw2LaRcZWlL9rrHVLQBaNyOW2JxgCijY3rTpPLPFw9nBmFl5iMXlN2y
         OxlQ==
X-Forwarded-Encrypted: i=1; AL+hErEgVntMFruS/+EeiM5UxG7kvYOhuYT6gif4yNTSkDJFt+mIybrX/P03xkWguk7ajONHQ0YVyosD20pfFkj0Yks=@vger.kernel.org
X-Gm-Message-State: APuU4Z8r2MkvkwLKuJDmy74zOsPCQ0d4RlfieM1iGhaZ49o2CtjzxwdR
	URPiIrIoSK7twnO6ahQHUEWYYMd12AijqX5dbmGkhYfOJsKuvB8chR95M/btOxe1
X-Gm-Gg: AZFdTZfCDj5oUWohdtfNWcqgkMD9H4hX+MHaFSbnBvNoO8dNK5OA4mArb07JcB26NY/
	J84fJA7muDh5y1pRq8/tUZr0qeiAfukqj7ea6qYpo/5aFq5RMDIFHtgl3qwliHbfzJsuHB2ue/+
	vKSRgE4vH55bsGRwty8BGVxH2G6y9g+cFwX+3igwHph/B8Hf0HF5YAIPdKH59/uso88B5UbtHje
	vdZ1rAQT9I44RsgLuV6uGRXkg9cakS1gkKCh2+Vn6kzmNq3fLU1Az10Mc2E9e13TZIAZx1zSjAd
	SWdE2YegFq2KJvVtlr6ko6X2Y9SQacjF6IsovAhcBRemNIXHBjmpRwRSha82+ju2S9ieBTKuxVx
	xmfA2qlX7HrO8V7+nUExJT2qiGvLaeaPkxCbmjtZokj8z8npfBVHQ8FFfLCXBIgGsrvRGYlAc5n
	V10YK92Yvs6AxkLdgJ1wyi+ILs3x5iBBRIT0aBYjpNn2mxmC93eihC70JROfL0zVLghDSoVJvut
	w24NpT5ghHCw/8BYvF81nEKQiDTZAkE93yCTT6Ck10z1uK2M5fyxH0YppU3qUKygA4zHVC1k5OB
	oD3JzQdPfGcPL3hDW4u0+x2wFChrBxjkrvi2whJ6dRjWU8JtJ7+WLSkpOMtcAwATOOsQZuFH0Ln
	/Jg==
X-Received: by 2002:a05:600c:354c:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc0ed1c1d4mr1187855e9.8.1796751598180;
        Tue, 08 Dec 2026 09:39:58 -0800 (PST)
Received: from barros-lenovo-ideapadloq ([2001:818:ea89:7900:b672:72b5:959d:7309])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm407993f8f.43.2026.12.08.09.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:39:57 -0800 (PST)
From: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	liam@infradead.org,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Subject: [PATCH] selftests/mm: don't hardcode /mnt/huge in hugetlb cgroup tests
Date: Tue,  8 Dec 2026 17:39:52 +0000
Message-ID: <20261208173952.565813-1-bxrrosbusiness@gmail.com>
X-Mailer: git-send-email 2.56.1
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

charge_reserved_hugetlb.sh and hugetlb_reparenting_test.sh mount
hugetlbfs on /mnt/huge, which they create first. When / is read-only,
as in a virtme-ng guest, mkdir fails and the tests fail:

  mkdir: cannot create directory '/mnt/huge': Read-only file system

Use a directory created with mktemp -d instead, as both scripts already
do for the cgroup mount point, and remove it on exit from the existing
trap, now moved into a function. Its commands can fail when nothing is
mounted, so ignore their errors, as charge_reserved_hugetlb.sh has
set -e enabled by then. Also use the variable in the one place of
hugetlb_reparenting_test.sh that still had /mnt/huge written out.

In charge_reserved_hugetlb.sh, only unmount when the directory is a
mount point, since it now exists before the first mount.

Signed-off-by: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
---
Tested in a virtme-ng guest on next-20261208 with CONFIG_MEMCG=y:
both tests pass with -cgroup-v2 and failed before. I only tested
cgroup v2.

 .../selftests/mm/charge_reserved_hugetlb.sh   | 38 +++++++++++--------
 .../selftests/mm/hugetlb_reparenting_test.sh  | 11 ++++--
 2 files changed, 30 insertions(+), 19 deletions(-)

diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
index 65065b1377b2..812a7ba0d970 100755
--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
+++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -17,7 +17,13 @@ if ! command -v killall >/dev/null 2>&1; then
 fi
 
 nr_hugepgs=$(cat /proc/sys/vm/nr_hugepages)
-trap 'echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages' EXIT INT TERM
+huge_mnt=$(mktemp -d) || exit 1
+function exit_cleanup() {
+  umount "$huge_mnt" 2>/dev/null  || true
+  rmdir "$huge_mnt" 2>/dev/null || true
+  echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages
+}
+trap exit_cleanup EXIT INT TERM
 
 fault_limit_file=limit_in_bytes
 reservation_limit_file=rsvd.limit_in_bytes
@@ -65,10 +71,10 @@ function cleanup() {
     echo $$ >$cgroup_path/tasks
   fi
 
-  if [[ -e /mnt/huge ]]; then
-    rm -rf /mnt/huge/*
-    umount /mnt/huge || echo error
-    rmdir /mnt/huge
+  if mountpoint -q "$huge_mnt"; then
+    rm -rf "${huge_mnt:?}"/*
+    umount $huge_mnt || echo error
+    rmdir $huge_mnt
   fi
   if [[ -e $cgroup_path/hugetlb_cgroup_test ]]; then
     rmdir $cgroup_path/hugetlb_cgroup_test
@@ -291,10 +297,10 @@ function cleanup_hugetlb_memory() {
   fi
   set -e
 
-  if [[ -e /mnt/huge ]]; then
-    rm -rf /mnt/huge/*
-    umount /mnt/huge
-    rmdir /mnt/huge
+  if mountpoint -q "$huge_mnt"; then
+    rm -rf "${huge_mnt:?}"/*
+    umount $huge_mnt
+    rmdir $huge_mnt
   fi
 }
 
@@ -321,11 +327,11 @@ function run_test() {
 
   setup_cgroup "hugetlb_cgroup_test" "$cgroup_limit" "$reservation_limit"
 
-  mkdir -p /mnt/huge
-  mount -t hugetlbfs -o pagesize=${MB}M none /mnt/huge
+  mkdir -p $huge_mnt
+  mount -t hugetlbfs -o pagesize=${MB}M none $huge_mnt
 
   write_hugetlbfs_and_get_usage "hugetlb_cgroup_test" "$size" "$populate" \
-    "$write" "/mnt/huge/test" "$method" "$private" "$expect_failure" \
+    "$write" "$huge_mnt/test" "$method" "$private" "$expect_failure" \
     "$reserve"
 
   cleanup_hugetlb_memory "hugetlb_cgroup_test"
@@ -377,11 +383,11 @@ function run_multiple_cgroup_test() {
   setup_cgroup "hugetlb_cgroup_test1" "$cgroup_limit1" "$reservation_limit1"
   setup_cgroup "hugetlb_cgroup_test2" "$cgroup_limit2" "$reservation_limit2"
 
-  mkdir -p /mnt/huge
-  mount -t hugetlbfs -o pagesize=${MB}M none /mnt/huge
+  mkdir -p $huge_mnt
+  mount -t hugetlbfs -o pagesize=${MB}M none $huge_mnt
 
   write_hugetlbfs_and_get_usage "hugetlb_cgroup_test1" "$size1" \
-    "$populate1" "$write1" "/mnt/huge/test1" "$method" "$private" \
+    "$populate1" "$write1" "$huge_mnt/test1" "$method" "$private" \
     "$expect_failure" "$reserve"
 
   hugetlb_difference1=$hugetlb_difference
@@ -402,7 +408,7 @@ function run_multiple_cgroup_test() {
   local reservation_usage_before_second_write=$(cat $cgroup1_reservation_usage)
 
   write_hugetlbfs_and_get_usage "hugetlb_cgroup_test2" "$size2" \
-    "$populate2" "$write2" "/mnt/huge/test2" "$method" "$private" \
+    "$populate2" "$write2" "$huge_mnt/test2" "$method" "$private" \
     "$expect_failure" "$reserve"
 
   hugetlb_difference2=$hugetlb_difference
diff --git a/tools/testing/selftests/mm/hugetlb_reparenting_test.sh b/tools/testing/selftests/mm/hugetlb_reparenting_test.sh
index 811912ae7d97..39891e17b9d4 100755
--- a/tools/testing/selftests/mm/hugetlb_reparenting_test.sh
+++ b/tools/testing/selftests/mm/hugetlb_reparenting_test.sh
@@ -12,7 +12,12 @@ if [[ $(id -u) -ne 0 ]]; then
 fi
 
 nr_hugepgs=$(cat /proc/sys/vm/nr_hugepages)
-trap 'echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages' EXIT INT TERM
+function exit_cleanup() {
+  umount "$MNT" 2>/dev/null || true
+  rmdir "$MNT" 2>/dev/null || true
+  echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages
+}
+trap exit_cleanup EXIT INT TERM
 
 usage_file=usage_in_bytes
 
@@ -48,7 +53,7 @@ else
     do_umount=1
   fi
 fi
-MNT='/mnt/huge'
+MNT=$(mktemp -d) || exit 1
 
 function get_machine_hugepage_size() {
   hpz=$(grep -i hugepagesize /proc/meminfo)
@@ -193,7 +198,7 @@ rmdir $CGROUP_ROOT/test1
 mkdir $CGROUP_ROOT/test1
 
 echo uncharge
-rm -rf /mnt/huge/*
+rm -rf "$MNT"/*
 
 cleanup
 
-- 
2.56.1

