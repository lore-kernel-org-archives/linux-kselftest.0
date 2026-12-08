Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697389;
	b=YLJkpp5N3K0ZkeyNhzp7PA2JJ7fWzc98lKpO/YJHXwfyJ6nzOId0XasTvG/3AjYhg5RC
	 Ig4LBjwtt6E5jITZw+BczIV1BnqYz7UG5IZnN2JXjzL7K+/C9ynZZWryR1JHSkak+p3iC
	 gJ1ZxmyPexGG40Lk29jrBJM2halN9N25LFytY2WZCnw7lXD2oOsjiwPadojjgkbtNRqNL
	 wz7sSHOOtjxDpUzXK2KdQYfTUKCI9ykkZ7HRCF5/LtcQimvrqNdGuxdd3jGlF8ogR0+Wb
	 8+Mpoi+KxrnqulYJasZrjw9qFtwFK1Jhivv2B51Zc2LcVYUsq5kpAVnF9yvUsEvwl+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697389;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=af+PYif8rCzLP75t8dmgfPNe6Q/UzNQms2lXbxie7Nw=;
	b=yyEoiXr/inFj8QgLX6ddQ7ELEksk4SzbyQXeHXWv3QJ535haTuBfmNaiWfOZFo8wUokT
	 pBckEc1j85HOYRUpSrPmwQvBf3/vlZVhOLOqqAwggR83vx3qHnZD34rFPPkCxwac8wSlE
	 EvZOEJENfhmfNQfKB72A5oM+r4a/2wQWOw9JgQnTkszAT4/k8Sp/u6HnJ7HmGr0YYn9m4
	 V+EdLXE2HEbP/SehFkFuRIdI4RTwDaZOE47hl+gh4HtIC63mBNTETZEJDtGQI3hNeil+e
	 L6sAqEK8IfqGI7swadkfspSLZfBHmhcwRFIakh7xXOcUw/i272aSjiFBPsxEX2hjwrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jDQfvErg;
	arc=none smtp.remote-ip=95.215.58.199
Received: from mta1.migadu.com (out-199.mta1.migadu.com [95.215.58.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614CD606A32F
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 02:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 614CD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jDQfvErg
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FjHdwhlnKaEZnYMau2h7Xy65/v3580ZEGNJGpfwAwXY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796697386; v=1; x=1797302186;
 b=jDQfvErg+RqFgUcNt07XyNPG5TNhXwA1rEl86a36ILGWtZXD38AAWixKOeVw5psg4r6+nMaf
 lp1f1r0Mck/aMtjN4leL6wQMPrCK4zIzN62v+rHKPAEXL9uVEkrl04ZLATutjI0vmfs2Y8w8JfK
 s6CFVH6EP0+sZpM5ZElI5S8c=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 62396d4743527cb4;
	Tue, 08 Dec 2026 02:36:26 +0000
X-Mizu-Trace-ID: 62396d4743527cb4
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 07 Dec 2026 21:36:18 -0500
Subject: [PATCH v2] selftests/mm: allocate the charge_reserved_hugetlb pool
 on node 0
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-fix-selftests-mm-hugetlb-rsvd-node0-v2-1-5f7f9fd2c12a@linux.dev>
X-B4-Tracking: v=1; b=H4sIACFtF2sC/5WNQQ6CMBBFr0K6dkxnAoiuvIdhAXSAJlBMpzQYw
 t2t3MDl+8l/b1fC3rKoR7Yrz9GKXVwCumSqGxs3MFiTWJGmEkmX0NsNhKc+sASBeYZxHThMLXi
 JBtxiWAPe8zavOn0rCFUyvT2n21l51YlHK2HxnzMa8bf+548ICH1BTdtwxRXSc7Ju3a6Go6qP4
 /gCx3DKLdYAAAA=
To: Andrew Morton <akpm@linux-foundation.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Kurt Lin <lylin1023@gmail.com>, Mina Almasry <almasrymina@google.com>, 
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

setup_cgroup() restricts each test cgroup to CPU 0 and memory node 0
when the cpuset controller is enabled in the parent cgroup, while
run_test() and run_multiple_cgroup_test() size the pool through
/proc/sys/vm/nr_hugepages.

The global count spreads the pages over all nodes, and a reservation
made from a task confined to node 0 can only count the free pages there.
With 8 nodes, the 10 pages of the first case end up 1 or 2 per node, so
the 5 page reservation fails and the test stops:

  # write_to_hugetlbfs: Error mapping the file: Cannot allocate memory
  # ERROR: timeout waiting for /sys/fs/cgroup/hugetlb_cgroup_test/hugetlb.2MB.rsvd.current to become '10485760'
  # expected (10485760) != actual (0): Reserved memory not charged to reservation usage.
  not ok 9 charge_reserved_hugetlb.sh -cgroup-v2 # exit=1

Size the pool through the node 0 sysfs file when the test cgroups get a
cpuset, and save and restore that same file on exit so the pages on the
other nodes stay as they were.

Fixes: 29750f71a9b4 ("hugetlb_cgroup: add hugetlb_cgroup reservation tests")
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
V1 -> V2:
- Use node 0 only when the test cgroups get a cpuset (Sashiko review)
- Save and restore the pool through the file that sizes it (Sashiko review)

v1: https://lore.kernel.org/r/20261206-fix-selftests-mm-hugetlb-rsvd-node0-v1-1-f52abae8e812@linux.dev
---
 .../testing/selftests/mm/charge_reserved_hugetlb.sh | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
index 65065b1377b24..546f97193e53f 100755
--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
+++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -16,9 +16,6 @@ if ! command -v killall >/dev/null 2>&1; then
   exit $ksft_skip
 fi
 
-nr_hugepgs=$(cat /proc/sys/vm/nr_hugepages)
-trap 'echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages' EXIT INT TERM
-
 fault_limit_file=limit_in_bytes
 reservation_limit_file=rsvd.limit_in_bytes
 fault_usage_file=usage_in_bytes
@@ -112,6 +109,20 @@ else
         MB_DISPLAY=$MB
 fi
 
+# setup_cgroup() confines the test cgroups to node 0 when they have cpuset,
+# so size the pool there: the global count spreads it over all nodes.
+nr_hugepages_file=/proc/sys/vm/nr_hugepages
+node0_file=/sys/devices/system/node/node0/hugepages
+node0_file+=/hugepages-$((MB * 1024))kB/nr_hugepages
+if [[ -w $node0_file ]] &&
+   { grep -qsw cpuset $cgroup_path/cgroup.subtree_control ||
+     [[ -e $cgroup_path/cpuset.mems ]]; }; then
+  nr_hugepages_file=$node0_file
+fi
+
+nr_hugepgs=$(cat $nr_hugepages_file)
+trap 'echo "$nr_hugepgs" > $nr_hugepages_file' EXIT INT TERM
+
 function setup_cgroup() {
   local name="$1"
   local cgroup_limit="$2"
@@ -317,7 +328,7 @@ function run_test() {
   oom_killed=0
 
   echo nr hugepages = "$nr_hugepages"
-  echo "$nr_hugepages" >/proc/sys/vm/nr_hugepages
+  echo "$nr_hugepages" >$nr_hugepages_file
 
   setup_cgroup "hugetlb_cgroup_test" "$cgroup_limit" "$reservation_limit"
 
@@ -372,7 +383,7 @@ function run_multiple_cgroup_test() {
   oom_killed2=0
 
   echo nr hugepages = "$nr_hugepages"
-  echo "$nr_hugepages" >/proc/sys/vm/nr_hugepages
+  echo "$nr_hugepages" >$nr_hugepages_file
 
   setup_cgroup "hugetlb_cgroup_test1" "$cgroup_limit1" "$reservation_limit1"
   setup_cgroup "hugetlb_cgroup_test2" "$cgroup_limit2" "$reservation_limit2"

---
base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
change-id: 20261206-fix-selftests-mm-hugetlb-rsvd-node0-194b48c07521

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

