Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796559483;
	b=ecKXrkpuULtj+iKwDuTgOkNofgH3cBxHnXTRpPA9oIrsVUID6brAqKZvcbSlkTuCD8RD
	 ROkdg5/3bRsrGRiVGIvf9ffT9vi91752cEgOo3rGmSsvHff0SwOyVRVr0b9k9M5TS1aoV
	 mzg/3in2+4ysPbnewAsNIK+j5I4mPUsMriSmrhPBdj95mhqY6AjvJbbW/Lh3xI1l4WsHA
	 lqJHd0aqPC5+uev8Vmrxkpi6pZNubn9FDAIk+r8HMqFp1F5CfYN/YkWom4ROzGpwuWGbK
	 w2w4a5FcaqCl4kMAutsMupwauZ1WIBxP0xunagrNf5BIHA8AhQeP/5TbJxcMTDoXfVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559483;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=Ww1g5Wbn0ueY4+ehdDDe9DBQFotttS+EsRJoxUUPhhE=;
	b=S6nCM/gDTwL0gHZ4KYIsKV8DcFglkENCUS/Mlqm/yfhc03XHvfBcRGjyc5ZGK8EyCL9/
	 xQl4xZLu10D+xaDqC4H99q0ROmcSfteqRi9DeHf4XJu3RnXyMxLxFDkbfAG6L4ReYk6/w
	 dV24c8ps52tW7owx1KyxD8lhVyfbcxgwgomWBw1v8Mn0Y4jhXxSbIgZ427gGQ4MpKZ45L
	 7MjXV5o4XzHL7JAwTzDbOW7EUFr3rEJx4WcxSrJK8OzFj9NBRySadzSFZDcJBJyehmX7I
	 rpIrZ3VcoNUvgl0aRYbd/kh5poBa3FgJM8YZ7QFrhRFxkQoBw1JmoQzuxelNjAKi2YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vF+KThmH;
	arc=none smtp.remote-ip=95.215.58.15
Received: from mta1.migadu.com (out-15.mta1.migadu.com [95.215.58.15])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC39606A321
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 12:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC39606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vF+KThmH
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lyyCLrE6fWbqm+soUaC60nhTpiWCk9FMqAYar386TPc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796559480; v=1; x=1797164280;
 b=vF+KThmHy7A2tT2HxVi+cpzkB5hYLCDTiThNvQY/eBpiu7EpzFLa0j1gxvy2FfMxiClvfgK5
 ai7yMW/xZc6poBl8n6jq0zaj+h2wK+GtZKKoFwfLWd0a4NJm6y7i6wwCjlrmi94s8iAwLQ3r22s
 a+NPN2794AofsMbQPCvePva0=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id daf98e628f432fe5;
	Sun, 06 Dec 2026 12:18:00 +0000
X-Mizu-Trace-ID: daf98e628f432fe5
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Sun, 06 Dec 2026 07:17:53 -0500
Subject: [PATCH] selftests/mm: allocate the charge_reserved_hugetlb pool on
 node 0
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
Message-Id: <20261206-fix-selftests-mm-hugetlb-rsvd-node0-v1-1-f52abae8e812@linux.dev>
X-B4-Tracking: v=1; b=H4sIAHBSFWsC/x2NwQqDMBAFf0X23IUkqFV/pfRQzVMXNEo2lYL47
 4Ye5zAzJymiQKkrToo4RGULGeyjoGH+hAksPjM542rrTM2j/FixjAmalNeV5++EtPQc9fAcNg/
 Dti37shnMs3KWcmmPyNr/8npf1w10EOJEdQAAAA==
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

Size the pool through the node 0 sysfs file instead, and fall back to
the global count where it does not exist.

Fixes: 29750f71a9b4 ("hugetlb_cgroup: add hugetlb_cgroup reservation tests")
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 tools/testing/selftests/mm/charge_reserved_hugetlb.sh | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
index 65065b1377b24..4f50b8dddf5ec 100755
--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
+++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -112,6 +112,19 @@ else
         MB_DISPLAY=$MB
 fi
 
+# setup_cgroup() restricts the test cgroups to node 0, so take the pool from
+# there: the global count spreads it over all nodes.
+function set_nr_hugepages() {
+  local node0=/sys/devices/system/node/node0/hugepages
+  node0+=/hugepages-$((MB * 1024))kB/nr_hugepages
+
+  if [[ -w $node0 ]]; then
+    echo "$1" >$node0
+  else
+    echo "$1" >/proc/sys/vm/nr_hugepages
+  fi
+}
+
 function setup_cgroup() {
   local name="$1"
   local cgroup_limit="$2"
@@ -317,7 +330,7 @@ function run_test() {
   oom_killed=0
 
   echo nr hugepages = "$nr_hugepages"
-  echo "$nr_hugepages" >/proc/sys/vm/nr_hugepages
+  set_nr_hugepages "$nr_hugepages"
 
   setup_cgroup "hugetlb_cgroup_test" "$cgroup_limit" "$reservation_limit"
 
@@ -372,7 +385,7 @@ function run_multiple_cgroup_test() {
   oom_killed2=0
 
   echo nr hugepages = "$nr_hugepages"
-  echo "$nr_hugepages" >/proc/sys/vm/nr_hugepages
+  set_nr_hugepages "$nr_hugepages"
 
   setup_cgroup "hugetlb_cgroup_test1" "$cgroup_limit1" "$reservation_limit1"
   setup_cgroup "hugetlb_cgroup_test2" "$cgroup_limit2" "$reservation_limit2"

---
base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
change-id: 20261206-fix-selftests-mm-hugetlb-rsvd-node0-194b48c07521

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

