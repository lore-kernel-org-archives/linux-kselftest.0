Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645406;
	b=qGgtVxByibq6lhfNax9mIuvBko1PjPT+E8AKQXOhe7zdESbLirNBBkckEnCcfHDMjUe7
	 jyVzHV7PW9Hntt47HaophhpQpe9CmmA0xd+Kcgy237xze0KEAt6IC0ZPql7poBcj6PwDt
	 TkXB/GCKM/LJZMl/0VIZ0+wFbLxw3r8UTMsPcxrzO0/vMdRg4WSA1rFRrUHUEPTDHc0lc
	 J+OiamxzCfcuwozLZxklcWmmHdQCu66/N+uVBHLWlIFffSRN05agEKFLm6HdfXgfOu5h8
	 ciJ2kdSKgE8x5/lJexy7RD0OROGse3ZM9qe6FSUwrewkHd+/Hy5Jei2VSlM+zaf724A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645406;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=rnjJkxvSxT9mNa2X0dNiD6OvosSOIE9hansZHpxAbLw=;
	b=YwtdMqY6DN96Rlqv1gHd9yPi8GPjaFLxQQ2a7akBVDfqpqwqVNR8Fb4qd/DRgxwT/han
	 oYjBt17nXvnAhuGnlugkgfKB4WmukR5CctyuzwLG16g834JXqrtlGUgMbCwoysxXxN4O8
	 TMktYBN5b5FEXGXEnRFeFPs21XoFY0Gbz5J5A6aXvDMesFugV1b/MmU32H5FNezT/WqPS
	 QqtS2IOVmAQIVPCNSJAfN9CAgu1PlSMyqDhoBvBf4r3TCtdlN9QYPzjB5MeTTOk+e3k5y
	 3RgLWkyP0nu5lKdQ1NMvwoskCtuVn3wIuNrqTMQpo9vX2p3K/M/WKiPH6XPWX3gnf5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RGJXgofO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818E5606A321
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 12:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 818E5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RGJXgofO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796645405;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rnjJkxvSxT9mNa2X0dNiD6OvosSOIE9hansZHpxAbLw=;
	b=RGJXgofOEjpZP5cbWfSCiFnXk0BHzzwMMxGVNrC6Q7AzQEJE+QKKifGSySmFtGwC1YiGsP
	kaDYG4c4E0dbnlevCCeX9PFspfgxrB48XZbTnq332R2zt8wDs03lyMp+fDwzGs/4vpiZZb
	xSDI2m9NAVQWPriO2XllSuVZuvJVeoU=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-690-OkKxo-7UMF2k4SSY849-EQ-1; Mon,
 7 Dec 2026 12:10:00 +0000
X-MC-Unique: OkKxo-7UMF2k4SSY849-EQ-1
X-Mimecast-MFC-AGG-ID: OkKxo-7UMF2k4SSY849-EQ_1796645398
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 0996B1802554;
	Mon,  7 Dec 2026 12:09:58 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 6EF7319560AF;
	Mon,  7 Dec 2026 12:09:53 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev@vger.kernel.org
Cc: Petr Oros <poros@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Jani Nikula <jani.nikula@intel.com>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Ivan Vecera <ivecera@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v7 13/14] selftests: dpll: add concurrency stress tests
Date: Mon,  7 Dec 2026 13:08:48 +0100
Message-ID: <20261207120849.1074905-14-poros@redhat.com>
In-Reply-To: <20261207120849.1074905-1-poros@redhat.com>
References: <20261207120849.1074905-1-poros@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

Extend the stress script with tests that register and unregister
devices from several processes at once and that keep a number of
devices with many pins live at the same time, checking that every one
of them is visible on netlink with all its pins.

The workers run in subshells, so the parent cannot track the device a
worker has in flight, and each worker removes it from its own exit
trap instead. The parent reserves a range of clock IDs for every
worker, so that the devices of a worker cannot collide with those of
another worker or of the parent and whatever a killed worker left
behind can be removed by name, at the end of the test and from the
cleanup handler. A range in which a device of such a name exists
already, left behind by an earlier run, is not handed to a worker, and
a worker clears the name of the device of the parent it inherits, so
that neither is removed with the devices of the worker. A worker that
a signal interrupts exits with the status of the signal, inside a trap
$? is the status of whatever ran last and the worker could pass for
one that finished.

The cleanup handler stops the recorded workers together with the jobs
of the shell, gives them a few seconds to run their exit traps before
forcing the survivors, and goes on without a worker that does not die,
since one stuck in the kernel would hang the teardown. bash reaps a
worker as soon as it exits, so a recorded pid may have been handed out
again by the time the handler runs, and it signals a pid after
checking that it is still a child of the script, which leaves a reused
pid to be signalled only between the check and the signal. A worker
whose devices cannot all be removed is a failure and stays recorded
for the handler. A helper that a worker stuck in the kernel runs, the
mkdir of a device for one, can outlive the forced kill of the worker,
and what it creates afterwards stays behind.

Deleting a device treats a part of it that is gone by the time its
step runs as removed, so that a removal running concurrently with the
one of a worker does not turn into a spurious failure. The workers
inherit the open lock file of the library, so the lock is held until
the script and every worker have exited.

Signed-off-by: Petr Oros <poros@redhat.com>
---
v7:
- no change of its own, the hunk of dpllsim_delete_device follows the
  shape that function has since patch 2 and one hunk of the library has
  the helper of patch 8 as its context

v6:
- say in the comment of pid_running and in the commit message that the
  check narrows the window of a reused pid to the moment between the
  check and the signal, it cannot close it
- regroup the commit message, the design of the workers and the
  behaviour of the cleanup handler sat in one unbroken block
- drop the Reviewed-by and the Acked-by, the comment and the commit
  message changed since they were given

v5:
- say in the commit message that what a stuck helper creates after the
  forced kill stays behind, as the comment in the code does
- do not hand a worker a clock-id range in which a device of this
  name exists already, clear the inherited name of the device of the
  parent in the worker, and keep a worker whose devices could not be
  removed recorded and fail the test
- ignore further signals in the TERM and INT handlers of the workers
  as well, and remove the device in flight from the handlers, a signal
  that came while a worker exited ended its exit trap
- drop the reseeding of RANDOM in the workers, bash does that for a
  subshell, and a sentence about the jobs builtin that does not hold
- keep the name prefix of the stress devices in one place
- say in a comment that the INT trap of a worker takes effect, bash
  starts it with INT ignored but lets it trap the signal
- report a failed pin dump of the many devices test once
- say that the range allocator must not be called from a subshell
- skip the concurrency and many devices tests when their counts are
  not positive numbers, and the many devices test when
  STRESS_PINS_PER_DEVICE is above 128
- check the clock-ids of a worker against every device in the dpllsim
  directory, by name and by clock-id, not only against the names of its
  own devices
- a device the many devices test fails to create and cannot remove is
  tracked for the cleanup handler now, see patch 2
- call the clock-id check of the library by its public name, see patch 2
- move the range of a worker past every taken one as the allocator of
  the library does for a clock-id, the test failed after three ranges
  that devices of earlier runs held

v4:
- signal a recorded pid only while it is still a running child of the
  script, bash reaps finished workers on its own and the pid may have
  been reused
- rename the "maximum devices" test to "many devices" and check that
  every device shows all its pins
- say what happens to a helper of a worker that is stuck in the kernel
- exit a signalled worker with the status of the signal, it could pass
  for one that finished

v3:
- follow the move of the selftests to
  tools/testing/selftests/drivers/dpll

v2:
- quote the failed and ret expansions (netdev CI shellcheck)

v6: https://lore.kernel.org/all/20261202153223.2725780-14-poros@redhat.com/
v5: https://lore.kernel.org/all/20261125090522.3777494-14-poros@redhat.com/
v4: https://lore.kernel.org/all/20261112130359.840795-14-poros@redhat.com/
v3: https://lore.kernel.org/all/20261109093523.931201-14-poros@redhat.com/
v2: https://lore.kernel.org/all/20261105151852.1844305-14-poros@redhat.com/
v1: https://lore.kernel.org/all/20261103093910.596225-14-poros@redhat.com/
---
 .../selftests/drivers/dpll/dpll_lib.sh        |  30 +-
 .../selftests/drivers/dpll/dpll_stress.sh     | 290 +++++++++++++++++-
 2 files changed, 311 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/drivers/dpll/dpll_lib.sh b/tools/testing/selftests/drivers/dpll/dpll_lib.sh
index 257a50193431b9..8ee89a3fa4298a 100644
--- a/tools/testing/selftests/drivers/dpll/dpll_lib.sh
+++ b/tools/testing/selftests/drivers/dpll/dpll_lib.sh
@@ -62,8 +62,9 @@ dpll_lib_check_prereqs()
 # DPLL_LOCK_FILE before it mounts or creates anything and skips when
 # another run holds it. A run of the feature tests against a device the
 # user provided takes it as well, two of them would change the same
-# pins. The file lives under /run rather than in the world-writable
-# /tmp, where a planted symlink could redirect the open.
+# pins. The workers a script forks inherit the open file and keep the
+# lock until they exit. The file lives under /run rather than in the
+# world-writable /tmp, where a planted symlink could redirect the open.
 DPLL_RUN_DIR="/run/dpll-selftest"
 DPLL_LOCK_FILE="$DPLL_RUN_DIR/lock"
 DPLL_LOCK_FD=""
@@ -737,8 +738,12 @@ dpllsim_undeploy()
 
 # Take the device offline and remove it together with all its pins.
 # Every step is attempted even when an earlier one failed, the return
-# value is non-zero when any did. A device that does not exist counts as
-# deleted.
+# value is non-zero when any did. A device that does not exist counts
+# as deleted, and so does a part of it that is gone by the time its
+# step runs, the live file of the undeploy and the pin or device
+# directory of an rmdir, so that a removal running concurrently, or an
+# earlier one whose later steps failed, does not turn into a spurious
+# failure here.
 # A device this reports as deleted is dropped from DPLLSIM_CREATED_NAME,
 # a cleanup handler that found its name there later would remove a
 # directory someone else created under that name since.
@@ -748,12 +753,12 @@ dpllsim_delete_device()
 	local pin_path ret=0
 
 	if [ -d "$dev_path" ]; then
-		dpllsim_undeploy "$1" || ret=1
+		dpllsim_undeploy "$1" || [ ! -e "$dev_path/live" ] || ret=1
 		for pin_path in "$dev_path"/pins/*/; do
 			[ -d "$pin_path" ] || continue
-			rmdir "$pin_path" || ret=1
+			rmdir "$pin_path" || [ ! -d "$pin_path" ] || ret=1
 		done
-		rmdir "$dev_path" || ret=1
+		rmdir "$dev_path" || [ ! -d "$dev_path" ] || ret=1
 	fi
 	if [ "$ret" -eq 0 ] && [ "$DPLLSIM_CREATED_NAME" = "$1" ]; then
 		DPLLSIM_CREATED_NAME=""
@@ -789,6 +794,17 @@ dpllsim_alloc_clock_id()
 	DPLLSIM_CLOCK_ID=$((DPLLSIM_NEXT_CLOCK_ID++))
 }
 
+# Set DPLLSIM_CLOCK_ID to the first of $1 consecutive clock-ids unique
+# within this test run and move the allocator past them, for a worker
+# that derives the clock-ids of its devices from it. A device the parent
+# creates afterwards cannot collide with one of the worker. Must not be
+# called from a subshell, the move of the allocator would be lost.
+dpllsim_alloc_clock_id_range()
+{
+	DPLLSIM_CLOCK_ID=$DPLLSIM_NEXT_CLOCK_ID
+	DPLLSIM_NEXT_CLOCK_ID=$((DPLLSIM_NEXT_CLOCK_ID + $1))
+}
+
 # Print the priority the standard layout gives the input pin of the
 # given name, nothing for another name.
 dpllsim_standard_pin_prio()
diff --git a/tools/testing/selftests/drivers/dpll/dpll_stress.sh b/tools/testing/selftests/drivers/dpll/dpll_stress.sh
index 46e6c3dc8f28b9..cbbaf5dafea38b 100755
--- a/tools/testing/selftests/drivers/dpll/dpll_stress.sh
+++ b/tools/testing/selftests/drivers/dpll/dpll_stress.sh
@@ -13,14 +13,27 @@ source "$SCRIPTDIR/dpll_lib.sh"
 
 ALL_TESTS="
 	test_rapid_create_delete
+	test_concurrent_workers
 	test_pin_state_flooding
+	test_many_devices
 	test_deploy_cycle
 "
 
 STRESS_ITERATIONS=${STRESS_ITERATIONS:-20}
 STRESS_STATE_CHANGES=${STRESS_STATE_CHANGES:-50}
+STRESS_DEVICES=${STRESS_DEVICES:-5}
+# The simulator accepts up to 128 pins per device (DPLLSIM_MAX_PINS)
+STRESS_PINS_PER_DEVICE=${STRESS_PINS_PER_DEVICE:-10}
+STRESS_CONCURRENT_PROCS=${STRESS_CONCURRENT_PROCS:-4}
+STRESS_WORKER_ITERATIONS=${STRESS_WORKER_ITERATIONS:-10}
 
 CREATED_DEVICES=()
+BACKGROUND_PIDS=()
+# Prefix of the name of a stress device, the clock-id follows
+STRESS_DEV_PREFIX="st"
+# Base clock-ids of the workers in flight, their devices are named
+# $STRESS_DEV_PREFIX<base + iteration>
+WORKER_BASES=()
 
 track_device()
 {
@@ -38,18 +51,130 @@ untrack_device()
 	CREATED_DEVICES=("${remaining[@]}")
 }
 
+# Remove whatever a worker started from the given base clock-id left
+# behind, which is the device in flight when the worker had to be killed.
+# A device that does not exist counts as deleted. Return 1 when a device
+# could not be removed.
+delete_worker_devices()
+{
+	local base=$1
+	local i name ret=0
+
+	for i in $(seq 1 "$STRESS_WORKER_ITERATIONS"); do
+		name="$STRESS_DEV_PREFIX$((base + i))"
+		if ! dpllsim_delete_device "$name"; then
+			log_info "cannot delete device $name"
+			ret=1
+		fi
+	done
+	return "$ret"
+}
+
+# Return 0 when no device left behind by an earlier run uses one of the
+# clock-ids a worker started from the given base clock-id would take.
+# Such a device is not this run's, it must not be removed with the
+# devices of the worker, and it may hold the clock-id, see
+# dpllsim_alloc_clock_id.
+worker_names_free()
+{
+	local base=$1
+	local i
+
+	for i in $(seq 1 "$STRESS_WORKER_ITERATIONS"); do
+		dpllsim_clock_id_taken $((base + i)) && return 1
+	done
+	return 0
+}
+
+# Return 0 while the process is a running child of this shell. bash
+# reaps a background child as soon as it exits and only keeps its status
+# for a later wait, so the pid of a worker that is gone can be handed
+# out again. A process that reused it has another parent, which is how
+# it is told apart. That narrows the window in which a reused pid could
+# be signalled to the moment between this check and the signal, it
+# cannot close it. A child that has exited but was not reaped yet is a
+# zombie, state Z in /proc/<pid>/stat, and counts as gone, or a wait on
+# it would spin until the forced kill.
+pid_running()
+{
+	local stat state ppid
+
+	# The state and the parent pid follow the parenthesized command
+	# name, which may contain spaces and parentheses. The ".*" is
+	# greedy, so the expression strips everything up to the last ") "
+	# of the line, and a ")" inside the name is harmless.
+	stat=$(sed 's/^.*) //' "/proc/$1/stat" 2>/dev/null) || return 1
+	read -r state ppid _ <<< "$stat"
+	[ "$ppid" = "$$" ] && [ "$state" != "Z" ]
+}
+
+# Return 0 once none of the given processes runs any more, 1 when some
+# still does after about five seconds.
+pids_gone()
+{
+	local i pid alive
+
+	for i in $(seq 1 50); do
+		alive=0
+		for pid in "$@"; do
+			pid_running "$pid" && alive=1
+		done
+		[ "$alive" -eq 0 ] && return 0
+		sleep 0.1
+	done
+	return 1
+}
+
 cleanup()
 {
 	# A second signal must not abort the teardown half way.
 	trap '' INT TERM
 
-	local dev
+	local pid dev base
+	local pids=() shell_jobs=()
+
+	# A worker forked right before the signal arrived may not be
+	# recorded yet, so the jobs of the shell are taken as well.
+	mapfile -t shell_jobs < <(jobs -p)
+	mapfile -t pids < <(printf '%s\n' "${BACKGROUND_PIDS[@]}" \
+				   "${shell_jobs[@]}" | grep . | sort -u)
+	# Only a process that is still a running child of this shell is
+	# signalled, see pid_running, a recorded pid may have been reused
+	# since its worker finished.
+	for pid in "${pids[@]}"; do
+		pid_running "$pid" && kill "$pid" 2>/dev/null
+	done
+	# Give the workers a few seconds to run their exit traps, then
+	# force the survivors and give those a few seconds to die. A
+	# worker stuck in the kernel does not die of the forced kill
+	# before whatever it waits for returns, and neither does a helper
+	# it runs, the mkdir of a device for one, which outlives the
+	# worker then. So only the workers that are gone are waited for
+	# and the teardown goes on without the rest. The removal of what
+	# such a worker or helper left behind can then fail or race with
+	# it, which is logged like any other failed removal, and what a
+	# stuck helper creates afterwards stays behind.
+	pids_gone "${pids[@]}"
+	for pid in "${pids[@]}"; do
+		pid_running "$pid" && kill -KILL "$pid" 2>/dev/null
+	done
+	pids_gone "${pids[@]}"
+	for pid in "${pids[@]}"; do
+		if pid_running "$pid"; then
+			log_info "worker $pid did not exit, giving up"
+		else
+			wait "$pid" 2>/dev/null
+		fi
+	done
 
 	defer_scopes_cleanup
 	for dev in "${CREATED_DEVICES[@]}"; do
 		dpllsim_delete_device "$dev" ||
 			log_info "cannot delete device $dev"
 	done
+	for base in "${WORKER_BASES[@]}"; do
+		delete_worker_devices "$base"
+	done
 	# The device whose creation a signal interrupted is recorded by the
 	# library alone, a double delete of a tracked one is harmless.
 	if [ -n "$DPLLSIM_CREATED_NAME" ]; then
@@ -77,7 +202,7 @@ create_stress_device()
 {
 	local clock_id=$1
 	local num_pins=$2
-	local name="st$clock_id"
+	local name="$STRESS_DEV_PREFIX$clock_id"
 	local i type freq dir prio
 	local dirs=(input output)
 
@@ -161,6 +286,110 @@ test_rapid_create_delete()
 	log_test "DPLL rapid create/delete ($STRESS_ITERATIONS iterations)"
 }
 
+# The exit trap of a worker. The worker runs in a subshell, so
+# track_device() cannot reach CREATED_DEVICES of the parent. Remove the
+# device in flight from the exit trap instead, or killing the worker
+# leaks it. The trap saves the exit status first, so that the removal
+# cannot mask a failed iteration. The handlers of TERM and INT pass it the
+# status a shell reports for the signal, inside a trap $? would be the
+# status of whatever ran last and an interrupted worker could pass for one
+# that finished. They ignore any further signal first, or a second one
+# would end the removal half way, and call it themselves, a signal that
+# comes while the worker exits is handled before the exit trap gets to the
+# removal, and the exit of the handler would end the exit trap there.
+worker_exit()
+{
+	local status=${1:-$?}
+
+	trap - EXIT
+	trap '' TERM INT
+	if [ -n "$DPLLSIM_CREATED_NAME" ]; then
+		dpllsim_delete_device "$DPLLSIM_CREATED_NAME"
+		DPLLSIM_CREATED_NAME=""
+	fi
+	exit "$status"
+}
+
+# Create and delete STRESS_WORKER_ITERATIONS devices with clock-ids
+# following the given base, in a subshell. Each worker derives its own
+# unique clock-ids from a range reserved for it, so its devices can never
+# be confused with those of another worker or of the parent. The parent
+# records the base of every worker, so that the device a killed worker
+# left behind can be removed by name.
+concurrent_worker()
+{
+	local base=$1
+	local i name failed=0
+
+	# The name of a device of the parent is inherited and must not be
+	# removed by the exit trap of the worker.
+	DPLLSIM_CREATED_NAME=""
+	trap worker_exit EXIT
+	# bash starts a worker with INT ignored, as it does every
+	# asynchronous command without job control, but lets the worker trap
+	# it. Only a signal ignored when the script started cannot be.
+	trap 'trap "" TERM INT; worker_exit 143' TERM
+	trap 'trap "" TERM INT; worker_exit 130' INT
+
+	for i in $(seq 1 "$STRESS_WORKER_ITERATIONS"); do
+		if ! create_stress_device $((base + i)) 3; then
+			failed=$((failed + 1))
+			continue
+		fi
+		name=$DPLLSIM_CREATED_NAME
+		dpllsim_delete_device "$name" ||
+			failed=$((failed + 1))
+	done
+
+	[ "$failed" -eq 0 ]
+}
+
+test_concurrent_workers()
+{
+	local pid base failed=0
+	local -a remaining=()
+
+	RET=0
+
+	stress_counts_valid \
+	    "DPLL concurrent workers ($STRESS_CONCURRENT_PROCS processes)" \
+	    STRESS_CONCURRENT_PROCS STRESS_WORKER_ITERATIONS || return
+
+	for _ in $(seq 1 "$STRESS_CONCURRENT_PROCS"); do
+		# Devices an earlier run left behind may hold clock-ids, the
+		# range moves past them as dpllsim_alloc_clock_id does for a
+		# single one. There are only so many, a free range comes.
+		while :; do
+			dpllsim_alloc_clock_id_range \
+				$((STRESS_WORKER_ITERATIONS + 1))
+			base=$DPLLSIM_CLOCK_ID
+			worker_names_free "$base" && break
+		done
+		WORKER_BASES+=("$base")
+		concurrent_worker "$base" &
+		BACKGROUND_PIDS+=($!)
+	done
+
+	for pid in "${BACKGROUND_PIDS[@]}"; do
+		wait "$pid" || failed=1
+	done
+	BACKGROUND_PIDS=()
+
+	check_err "$failed" "some concurrent workers failed"
+
+	# A worker whose devices could not all be removed stays recorded,
+	# so that the cleanup handler tries again.
+	for base in "${WORKER_BASES[@]}"; do
+		if ! delete_worker_devices "$base"; then
+			check_err 1 "cannot delete the devices of worker $base"
+			remaining+=("$base")
+		fi
+	done
+	WORKER_BASES=("${remaining[@]}")
+
+	log_test "DPLL concurrent workers ($STRESS_CONCURRENT_PROCS processes)"
+}
+
 test_pin_state_flooding()
 {
 	local clock_id name dev_id pin_ids pin_id i last state fails=0
@@ -231,6 +460,63 @@ test_pin_state_flooding()
 	log_test "DPLL pin state flooding"
 }
 
+test_many_devices()
+{
+	local i clock_id created=0 visible dev_id pin_ids
+	local test_devs=() clock_ids=()
+
+	RET=0
+
+	stress_counts_valid "DPLL many devices ($STRESS_DEVICES devices)" \
+	    STRESS_DEVICES STRESS_PINS_PER_DEVICE || return
+	if [ "$STRESS_PINS_PER_DEVICE" -gt 128 ]; then
+		log_test_skip "DPLL many devices ($STRESS_DEVICES devices)" \
+			      "STRESS_PINS_PER_DEVICE is above 128"
+		return
+	fi
+
+	for i in $(seq 1 "$STRESS_DEVICES"); do
+		dpllsim_alloc_clock_id; clock_id=$DPLLSIM_CLOCK_ID
+		create_stress_device "$clock_id" \
+				     "$STRESS_PINS_PER_DEVICE" || break
+		track_device "$DPLLSIM_CREATED_NAME"
+		test_devs+=("$DPLLSIM_CREATED_NAME")
+		clock_ids+=("$clock_id")
+		created=$((created + 1))
+	done
+
+	if [ "$created" -lt "$STRESS_DEVICES" ]; then
+		check_err 1 "created only $created of $STRESS_DEVICES devices"
+	fi
+
+	# Every created device must be visible on netlink with all its
+	# pins.
+	visible=0
+	for clock_id in "${clock_ids[@]}"; do
+		dev_id=$(dpll_device_wait_by_clock_id "$clock_id" dpllsim) ||
+			continue
+		visible=$((visible + 1))
+		if ! dpll_pin_ids_read pin_ids dpll_pin_get_ids "$dev_id"; then
+			check_err 1 "pin dump failed"
+		elif [ "${#pin_ids[@]}" -ne "$STRESS_PINS_PER_DEVICE" ]; then
+			check_err 1 "device $dev_id has ${#pin_ids[@]} pins"
+		fi
+	done
+	if [ "$visible" -ne "$created" ]; then
+		check_err 1 "only $visible of $created devices visible"
+	fi
+
+	for i in "${test_devs[@]}"; do
+		if dpllsim_delete_device "$i"; then
+			untrack_device "$i"
+		else
+			check_err 1 "cannot delete device $i"
+		fi
+	done
+
+	log_test "DPLL many devices ($STRESS_DEVICES devices)"
+}
+
 test_deploy_cycle()
 {
 	local clock_id name i
-- 
2.56.1

