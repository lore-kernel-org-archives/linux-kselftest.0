Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648437;
	b=FoHOWVHugq/3Qjwd9wT55aEI6UGmKrzt8gCDvE0HjG1Fh316SZwau6wf0ovFDsIFjloa
	 MEGxXFXn/MQtqw5tca9NJtovuUm4SV2TElTz4CMpo60zcxtnAb7JQJ3DAHedcW8nZfgiF
	 AwrQb390Qd/qb/NkAY38fg3SMeGm4pJ0dUcoxMHI01LN2K92js1CDnoWN/7i7qGGXGw8l
	 KmIddOaoTU0YODHeEJnXphWZ7aPv4+/lPDDcUbQ+Ep++hnGrUclhINd9KPy6bgmvA2JQS
	 M3lWw2WA/Tdxo/vyum09IDFCWhZV6Y/sdgjLwzgBV7RwDpnMlpV5qaiWw7xWAdB6lMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648437;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jSaeHiDSiMKmcqC9lkmZJGhQbllIsb50dfu9RczfsT0=;
	b=MNUGEXTw3l4/wHLl91f9GQIjNYMHWpTQdIgsfaCSGjCCFKQoz6dfsTqJSVACvyc0Knsm
	 FFH+k9hAHXzQQruG5pWq3iAPQfksu/SeFRXQfzhm31k9efth9btG/iNfpGRSw/mshqf/9
	 xq0nb6/heVs94VJjl97t0tCpB1JwMeaRqpQl0XiCsUNZQTlmSlnvDz8aK0Xn+TMY/Ta/C
	 M0P72VDPXcnIHSGZLaFWFS8mHTOD+JV08IF3lfaWNVreRk9WIc92qtG5R/WLEJ64kBzYa
	 +U+5GgzrKgXMJEG8tMie74qnf84z1pZCK9uxWZhhVfgw7Mt1qMGOAiK7ky0a07magGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=UhyWf5id;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C87D606A32D
	for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 02:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=UhyWf5id
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66C461F000D9;
	Sat, 19 Dec 2026 02:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797648436;
	bh=jSaeHiDSiMKmcqC9lkmZJGhQbllIsb50dfu9RczfsT0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UhyWf5idAJ4gWQ+9ke0PW+P+Wa8yjTSmpNfVhT1XiEoHIcPtL/8WE+RoUV0tgcrns
	 VYfJGF3joQK/hjYCbbygKajl2Z9lbcmfakiiF6X9EkjVo+Dym58eFMwjspYJs/e85C
	 xmI656nqWk4KANoM+Ypz9YpqVmPq0t50t8LpJCIw=
Date: Fri, 18 Dec 2026 18:47:15 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, liam@infradead.org, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko
 <mhocko@suse.com>, Shuah Khan <shuah@kernel.org>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, Kurt Lin <lylin1023@gmail.com>
Subject: Re: [PATCH] selftests/mm: don't hardcode /mnt/huge in hugetlb
 cgroup tests
Message-Id: <20261218184715.b72339b7d43c2c27e5c79ade@linux-foundation.org>
In-Reply-To: <20261208173952.565813-1-bxrrosbusiness@gmail.com>
References: <20261208173952.565813-1-bxrrosbusiness@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  8 Dec 2026 17:39:52 +0000 Guilherme Pinto Barros <bxrrosbusiness@gmail.com> wrote:

> charge_reserved_hugetlb.sh and hugetlb_reparenting_test.sh mount
> hugetlbfs on /mnt/huge, which they create first. When / is read-only,
> as in a virtme-ng guest, mkdir fails and the tests fail:
> 
>   mkdir: cannot create directory '/mnt/huge': Read-only file system
> 
> Use a directory created with mktemp -d instead, as both scripts already
> do for the cgroup mount point, and remove it on exit from the existing
> trap, now moved into a function. Its commands can fail when nothing is
> mounted, so ignore their errors, as charge_reserved_hugetlb.sh has
> set -e enabled by then. Also use the variable in the one place of
> hugetlb_reparenting_test.sh that still had /mnt/huge written out.
> 
> In charge_reserved_hugetlb.sh, only unmount when the directory is a
> mount point, since it now exists before the first mount.

Thanks.

I spun up a fix for the Sashiko things.  Then added another fix for the
problems which were discovered during testing those two patches.  So
now it's your-patch plus 2 -fixes.

And...  I'm done with burning tokens on this monstrosity.  It needs to
go away.  Kurt, please save us.


From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests/mm: keep temporary hugetlb mountpoints until exit
Date: Fri, 18 Dec 2026 12:35:39 -0800

Keep the directories allocated by mktemp for the lifetime of both hugetlb
cgroup tests.  Unmount between cases without giving up the pathname or
recreating it.  Delete each directory only on exit, and make INT and TERM
exit so the scripts cannot resume after cleanup.

Initialize MNT before installing the reparenting test's exit trap so an
early exit cannot act on a value inherited from the environment.  Quote
huge_mnt when passing it to mount and umount so TMPDIR can contain
whitespace or glob characters.

Link: https://lore.kernel.org/r/20261208173952.565813-1-bxrrosbusiness@gmail.com
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-259304@kernel.org
Cc: David Hildenbrand <david@kernel.org>
Cc: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: Kurt Lin <lylin1023@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
---
Tested on x86_64 (7.4-rc6, cgroup v2), each run on a fresh boot.  "Before"
is the two scripts with "selftests/mm: don't hardcode /mnt/huge in hugetlb
cgroup tests" alone, "after" has this patch on top.

- Plain runs: both scripts exit 0 before and after and leave no mount,
  directory or cgroup behind.

- mkdir + rmdir calls on the mount point in one run (strace):
  charge_reserved_hugetlb.sh 76 + 76 before, 1 + 1 after;
  hugetlb_reparenting_test.sh 3 + 3 before, 1 + 1 after.

- SIGINT or SIGTERM while a test case had hugetlbfs mounted.  Before: the
  trap unmounted and removed the directory, then the script carried on to
  its end and exited 0.  After: exit 130 or 143 within a second, no mount
  or directory left, nr_hugepages restored.  The test cgroups (a and test1,
  or hugetlb_cgroup_test) are left behind, because the scripts' own
  cleanup() does not run on that path.

- MNT exported and naming a mounted tmpfs which holds a file, SIGTERM sent
  during the first mount call of hugetlb_reparenting_test.sh (mount was
  slowed down to make room for that).  Before: the tmpfs was unmounted and
  its directory removed.  After: exit 143, tmpfs and file untouched.

- TMPDIR="/tmp/a b*": charge_reserved_hugetlb.sh failed with "mount: bad
  usage" before and passes after.  hugetlb_reparenting_test.sh passes
  before and after.

- Same before and after: a helper which exits 1 part way through a case
  (exit 1, mount and directory removed) and a umount which fails with
  EBUSY (the mount and its directory stay).

- shellcheck 0.12.0 findings: charge_reserved_hugetlb.sh 99 before, 91
  after (eight fewer SC2086 notes); hugetlb_reparenting_test.sh 34 before
  and after.

Not tested: cgroup v1.

 tools/testing/selftests/mm/charge_reserved_hugetlb.sh  |   16 ++++------
 tools/testing/selftests/mm/hugetlb_reparenting_test.sh |   14 +++++---
 2 files changed, 15 insertions(+), 15 deletions(-)

--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh~selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix
+++ a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -23,7 +23,9 @@ function exit_cleanup() {
   rmdir "$huge_mnt" 2>/dev/null || true
   echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages
 }
-trap exit_cleanup EXIT INT TERM
+trap exit_cleanup EXIT
+trap 'exit 130' INT
+trap 'exit 143' TERM
 
 fault_limit_file=limit_in_bytes
 reservation_limit_file=rsvd.limit_in_bytes
@@ -73,8 +75,7 @@ function cleanup() {
 
   if mountpoint -q "$huge_mnt"; then
     rm -rf "${huge_mnt:?}"/*
-    umount $huge_mnt || echo error
-    rmdir $huge_mnt
+    umount "$huge_mnt" || echo error
   fi
   if [[ -e $cgroup_path/hugetlb_cgroup_test ]]; then
     rmdir $cgroup_path/hugetlb_cgroup_test
@@ -304,8 +305,7 @@ function cleanup_hugetlb_memory() {
 
   if mountpoint -q "$huge_mnt"; then
     rm -rf "${huge_mnt:?}"/*
-    umount $huge_mnt
-    rmdir $huge_mnt
+    umount "$huge_mnt"
   fi
 }
 
@@ -332,8 +332,7 @@ function run_test() {
 
   setup_cgroup "hugetlb_cgroup_test" "$cgroup_limit" "$reservation_limit"
 
-  mkdir -p $huge_mnt
-  mount -t hugetlbfs -o pagesize=${MB}M none $huge_mnt
+  mount -t hugetlbfs -o pagesize=${MB}M none "$huge_mnt"
 
   write_hugetlbfs_and_get_usage "hugetlb_cgroup_test" "$size" "$populate" \
     "$write" "$huge_mnt/test" "$method" "$private" "$expect_failure" \
@@ -388,8 +387,7 @@ function run_multiple_cgroup_test() {
   setup_cgroup "hugetlb_cgroup_test1" "$cgroup_limit1" "$reservation_limit1"
   setup_cgroup "hugetlb_cgroup_test2" "$cgroup_limit2" "$reservation_limit2"
 
-  mkdir -p $huge_mnt
-  mount -t hugetlbfs -o pagesize=${MB}M none $huge_mnt
+  mount -t hugetlbfs -o pagesize=${MB}M none "$huge_mnt"
 
   write_hugetlbfs_and_get_usage "hugetlb_cgroup_test1" "$size1" \
     "$populate1" "$write1" "$huge_mnt/test1" "$method" "$private" \
--- a/tools/testing/selftests/mm/hugetlb_reparenting_test.sh~selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix
+++ a/tools/testing/selftests/mm/hugetlb_reparenting_test.sh
@@ -12,12 +12,15 @@ if [[ $(id -u) -ne 0 ]]; then
 fi
 
 nr_hugepgs=$(cat /proc/sys/vm/nr_hugepages)
+MNT=$(mktemp -d) || exit 1
 function exit_cleanup() {
   umount "$MNT" 2>/dev/null || true
   rmdir "$MNT" 2>/dev/null || true
   echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages
 }
-trap exit_cleanup EXIT INT TERM
+trap exit_cleanup EXIT
+trap 'exit 130' INT
+trap 'exit 143' TERM
 
 usage_file=usage_in_bytes
 
@@ -53,7 +56,6 @@ else
     do_umount=1
   fi
 fi
-MNT=$(mktemp -d) || exit 1
 
 function get_machine_hugepage_size() {
   hpz=$(grep -i hugepagesize /proc/meminfo)
@@ -74,9 +76,10 @@ fi
 function cleanup() {
   echo cleanup
   set +e
-  rm -rf "$MNT"/* 2>/dev/null
-  umount "$MNT" 2>/dev/null
-  rmdir "$MNT" 2>/dev/null
+  if mountpoint -q "$MNT"; then
+    rm -rf "$MNT"/* 2>/dev/null
+    umount "$MNT" 2>/dev/null
+  fi
   rmdir "$CGROUP_ROOT"/a/b 2>/dev/null
   rmdir "$CGROUP_ROOT"/a 2>/dev/null
   rmdir "$CGROUP_ROOT"/test1 2>/dev/null
@@ -154,7 +157,6 @@ function setup() {
     echo 0 >$CGROUP_ROOT/a/b/cpuset.cpus
   fi
 
-  mkdir -p "$MNT"
   mount -t hugetlbfs none "$MNT"
 }
 
_



From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests/mm: remove the test cgroups when a hugetlb cgroup test exits early
Date: Fri, 18 Dec 2026 17:25:00 -0800

After SIGINT or SIGTERM in the middle of a case or between cases,
charge_reserved_hugetlb.sh leaves the cgroup hugetlb_cgroup_test behind
and hugetlb_reparenting_test.sh leaves the cgroup a. 
hugetlb_reparenting_test.sh also leaves a when a command fails under set
-e.

The exit trap unmounts hugetlbfs and removes the mount point, but it does
not run the cleanup() which removes the cgroups.  Call cleanup() from the
trap.  A cgroup cannot be removed while a task is in it, so first wait for
write_to_hugetlbfs to finish, after sending it SIGINT in
charge_reserved_hugetlb.sh, where it can be sleeping.

cleanup() is defined after the script has worked out its cgroup root, so
the trap only calls it once it exists and cannot act on a cgroup_path or
CGROUP_ROOT taken from the environment.

Link: https://lore.kernel.org/r/20261208173952.565813-1-bxrrosbusiness@gmail.com
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: Kurt Lin <lylin1023@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
---
Tested on x86_64 with cgroup v2, each script with and without this change.

SIGINT and SIGTERM were sent to the script and to its process group,
before cleanup() is defined, in the middle of a case and between cases.
Without the change a test cgroup was left in 16 of 24 runs.  With it
nothing was left in any run which ended.  Three runs with a writer which
had been made to sleep were cut off after 25 seconds, while the trap was
still waiting for that writer.

A command failing under set -e in the middle of a case:
hugetlb_reparenting_test.sh left a without the change and nothing with it.

The exit statuses are unchanged: 130, 143, 1, 4 for the skip and 0.  A
normal run prints the same output.  A cgroup_path or CGROUP_ROOT in the
environment which named a directory holding a, test1 and
hugetlb_cgroup_test was left alone.  shellcheck reports nothing on the
added lines.

The trap now waits for a write_to_hugetlbfs which is still running.
hugetlb_reparenting_test.sh does not signal it, so there a SIGINT is only
acted on once the writer has finished: after 33 seconds with a writer
made to sleep for 30.  The real writer ends within seconds.  A writer
which ignores SIGINT holds up the exit of charge_reserved_hugetlb.sh with
or without this change.

Not tested with cgroup v1.

 tools/testing/selftests/mm/charge_reserved_hugetlb.sh  |    8 ++++++++
 tools/testing/selftests/mm/hugetlb_reparenting_test.sh |    4 ++++
 2 files changed, 12 insertions(+)

--- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh~selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix-2
+++ a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
@@ -19,6 +19,14 @@ fi
 nr_hugepgs=$(cat /proc/sys/vm/nr_hugepages)
 huge_mnt=$(mktemp -d) || exit 1
 function exit_cleanup() {
+  set +e
+  # cleanup() is not defined until cgroup_path has been set.
+  if declare -F cleanup >/dev/null; then
+    # A cgroup cannot be removed while a task is still in it.
+    killall -2 write_to_hugetlbfs 2>/dev/null
+    wait
+    cleanup >/dev/null 2>&1
+  fi
   umount "$huge_mnt" 2>/dev/null  || true
   rmdir "$huge_mnt" 2>/dev/null || true
   echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages
--- a/tools/testing/selftests/mm/hugetlb_reparenting_test.sh~selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix-2
+++ a/tools/testing/selftests/mm/hugetlb_reparenting_test.sh
@@ -14,6 +14,10 @@ fi
 nr_hugepgs=$(cat /proc/sys/vm/nr_hugepages)
 MNT=$(mktemp -d) || exit 1
 function exit_cleanup() {
+  # A cgroup cannot be removed while a task is still in it.
+  wait
+  # cleanup() is not defined until CGROUP_ROOT has been set.
+  declare -F cleanup >/dev/null && cleanup >/dev/null
   umount "$MNT" 2>/dev/null || true
   rmdir "$MNT" 2>/dev/null || true
   echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages
_

