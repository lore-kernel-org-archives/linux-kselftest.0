Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390917;
	b=S+ASmEdAsk5zErKo6Yylrvgx7TbEs87ncBWreNWaUhpmtJYTEngUKGqUzrtpxxaOBPxw
	 WoXsmoRD7SOmyr6x3M82fbtTSHfbgE0+uVHZOPUPKZn9gQyarnr5r+g4g0MtCguIFbnYD
	 wImW4RervUxtSPXkxhoqrynXT710xUeYtZqjVA7Vuusv99TDvJHyfoAvoffxsWxSoHlih
	 W/vJbBvuhZ0UGp5cRgpobct+SR3ZpDrxyGM6KdtHwFaEZKFP/DCOmok2niilfpm1qMv9E
	 Pmq1a2dxxF1i1ShuY1jgf82Yrr9I0+7w/NuraJTsTD16dJwbJI3LGbAOr8F4BPG1tMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xBy1iqiCCvj/m0XHRPX/yIFpYZqR9PwOtHklYNoYTAw=;
	b=nx3j0Y6fDfbigcZXsZ2CV6G+PjlTRXmMgJHtSRZZIZSk8Enh0LMEZhmbCAnIm0SXHL+F
	 87b+rWDkHvglBfrb60ajchZ8h/4+JQMtt4kNjRhrI9cgM0ud4s6Pwuo6hEWs4jeDru2Xn
	 OvJPOMOzYn3qoUDIBtINbUX7Xgi2cW6evY56L49/jskbpSP8E3jCSQKbJ4nm4L5GFscqe
	 PSFG+dzj+b7KRAwCZJ91raQfYFCo5jyv2trR0KYmXO7S77JEBQHXIa21XOPq3pUSl993m
	 L0wPfsn9T4aS+Dqiqs8CfXxWxg6JBAMNouA5xzwPEt7t6cYcRJ0NoRqjysUddQJuhiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=geiqh61a;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC85606A31F
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 17:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBC85606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=geiqh61a
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bbf844da7dso1399920a91.3
        for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 09:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390916; x=1798995716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xBy1iqiCCvj/m0XHRPX/yIFpYZqR9PwOtHklYNoYTAw=;
        b=geiqh61axuIJWZTvrXO/7tWZ3xzvGG5G0SLKARf5ktYUsvo8uwQWiE8GZltZZxzZlH
         EciARMGrr90oYMuJgdk+2FEtzpAnxKKiSWSxOmZorN58S8PKCkOwQwkeoYPbELQ9K0NA
         1K8h1EntnP1YWwoEJj4/23A2MOHQlijo5zPXyutnwU871xN2CsenOp9m708Cx/mkUHXy
         5o8EY7mFS9qlw9OuQvgGq05Vo5eizWX/UDUyC/FIn35btLvUlQuCY+0u77Z6ETniqvLq
         Npm1QVmxLrSFzfhrw1xfW+4KyCYOdLr8VIpRMdsw/PxtgoQHF+bg1RKhPyfaAktJv8sH
         RJHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390916; x=1798995716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xBy1iqiCCvj/m0XHRPX/yIFpYZqR9PwOtHklYNoYTAw=;
        b=AGaiiBIiKpmfehIVvH2+Pn5+9OsC7qZ6rVvBhuESqMotUlIg51F3EkwKD12zlS+LdV
         uVyyb8TGMtJx+uO4NwrM19ghWMIagKlV7yEu0FZjUoLUxshagtg8h/iUeJOH6cVf6QYd
         lcqja955u12ERiaIYrSPlQrMLlC3voh2/EK3LqnnvPZXvja9NGjQ97tM80JmdE3jie83
         7G98liP02MxB3LsRGBlGnYjV0+5w4cvAGJ0EU3j8OvM61guvoA95/9NCPT/nrD2jKOd1
         HdkDaabCB8cjk6RmhgzLV30CZNu/7HRAaIK/Cm/xT11ykpJmtPMPdWPVrtzo9OO0qQ6P
         wSnQ==
X-Forwarded-Encrypted: i=1; AL+hErFIKX1+p0gLQDExWt0BC42WZYLjYTXhCmYhYzDy3F19NzM5mdG52XYui3r4poyqGekF2KIho6PZsHmZsyTRdiU=@vger.kernel.org
X-Gm-Message-State: AB4q+uETFe6ivDb2+ozmFL6cloS26P0bpAbpFTEnwGVt1OvD3xlw9aqf
	ESwf+lJKOljQ92KQKORLONPxBypc/I8RoaBD0poWOjUEjlnpP20I+l7Q
X-Gm-Gg: AZFdTZeMGIi0tZm1Y8cGZiKomIYanbNN288KoEGFgKzf9JJrej/RjEG3eKX3Y1ZZLu1
	+lduca679s2G33u7kaV7OAb2duFaqIBR3Ow1kQXo2dt+8uRZBoJziQuXvKAPJ3RG9zx3Nh7VxAU
	WhpL23mVPtO+YPJVfxuOQlNJCM/qmeaEGCjrUhTPDnKyx+aSqaFaeMutcYhBjp70j3UCueWz61u
	XifAgZ69NGD0/kAOpB1aSg2Bgt94q3xHt5nLw5DafqIRxgHQj+yw6KmIpsDwbm0vo5aSEk6eS9P
	Qn88LHRrL0wpnqWDYfNHu1LAwcYTQmOMHs3DZAWy4zjGU8bK5ZwuJpdc+FXejYWCe0onABKqFni
	tUUMf8+RhpTyn1ccBTVf3ASRR12j7fVp2uq9bD9rKRnAX4VYZrQ03OjNTVAi4tSsZPdr2Ehxaqg
	Hfq8EBauj4CfZANYQTSX6umaisdBk8WUFDRxHeckxutClsQCYP/glgf4f4DDNaTrxT8ietJkuLG
	nLbNCRuwsNH9do8csJEQ6dOzI1xpYdsEobjUaWeNr20oY+Jzm6ltCMP5hXNZiRFTd5SmSzeI3uv
	anebXGvJAuPjOjtQU7yQqSHrCVcP/tOljECfSFlYUjHV1li+bSfPQeBcC5RNgiYySQZr/h8brb7
	fho81bEHv1CMaRM+zJH8tOl3biPTwoFn3PVprGj2py4X6YhbDj7k6i2dIi9t3rTqpVo33gqauDo
	89OYUdBaT/mWg=
X-Received: by 2002:a17:90b:3c91:b0:3bb:66f0:4aae with SMTP id 98e67ed59e1d1-3bbbb7e0d40mr13214250a91.66.1798390916034;
        Sun, 27 Dec 2026 09:01:56 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:54 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	shuah@kernel.org,
	frederic@kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 07/14] rcutorture: Plan CPU affinity with gawk before starting a batch
Date: Mon, 28 Dec 2026 01:01:00 +0800
Message-ID: <1091314be5bbbe3301ca5484870a891bc24050a1.1798390398.git.kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798390398.git.kunwu.chan@gmail.com>
References: <cover.1798390398.git.kunwu.chan@gmail.com>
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

The CPU allocator uses arrays of arrays.  With mawk as the default
awk, kvm.sh can report success with an empty batch and a rerun can
lose its CPU assignments.

Use gawk in both paths.  Compute all assignments before starting
jitter or any guest so that a failure on the second scenario leaves
the first one unstarted.  Honor --no-affinity on the initial run
and save it in qemu-cmd for reruns.

Fixes: cdeef67d8fed ("torture: Make kvm.sh select per-scenario affinity masks")
Fixes: a5202e173d3b ("torture: Make kvm-test-1-run-batch.sh select per-scenario affinity masks")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-test-1-run-batch.sh    | 29 ++++++++++++-------
 .../rcutorture/bin/kvm-test-1-run.sh          |  4 +++
 tools/testing/selftests/rcutorture/bin/kvm.sh | 12 ++++----
 3 files changed, 29 insertions(+), 16 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-batch.sh b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-batch.sh
index f87046b702d8..08ff25699942 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-batch.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-batch.sh
@@ -45,19 +45,14 @@ done
 grep '^#' $1/qemu-cmd | sed -e 's/^# //' > $T/qemu-cmd-settings
 . $T/qemu-cmd-settings
 
-# Start up jitter, start each scenario, wait, end jitter.
-echo ---- System running test: `uname -a`
-echo ---- Starting kernels. `date` | tee -a log
-$TORTURE_JITTER_START
-kvm-assign-cpus.sh /sys/devices/system/node > $T/cpuarray.awk
+# Plan the whole batch before starting jitter or launching any guests.
+declare -A affinity_export
+kvm-assign-cpus.sh /sys/devices/system/node > $T/cpuarray.awk || exit $?
 for i in "$@"
 do
-	echo ---- System running test: `uname -a` > $i/kvm-test-1-run-qemu.sh.out
-	echo > $i/kvm-test-1-run-qemu.sh.out
-	export TORTURE_AFFINITY=
-	kvm-get-cpus-script.sh $T/cpuarray.awk $T/cpubatches.awk $T/cpustate
 	if test -z "${TORTURE_NO_AFFINITY}"
 	then
+		kvm-get-cpus-script.sh $T/cpuarray.awk $T/cpubatches.awk $T/cpustate || exit $?
 		cat << '		___EOF___' >> $T/cpubatches.awk
 		END {
 			affinitylist = "";
@@ -77,9 +72,21 @@ do
 		}
 		___EOF___
 		cpu_count="`grep '# TORTURE_CPU_COUNT=' $i/qemu-cmd | sed -e 's/^.*=//'`"
-		affinity_export="`awk -f $T/cpubatches.awk -v cpu_count="$cpu_count" -v scenario=$i < /dev/null`"
-		$affinity_export
+		affinity_export[$i]=$(gawk -f "$T/cpubatches.awk" -v cpu_count="$cpu_count" \
+			-v scenario="$i" < /dev/null) || exit $?
 	fi
+done
+
+# Start up jitter, start each scenario, wait, end jitter.
+echo ---- System running test: `uname -a`
+echo ---- Starting kernels. `date` | tee -a log
+$TORTURE_JITTER_START
+for i in "$@"
+do
+	echo ---- System running test: `uname -a` > $i/kvm-test-1-run-qemu.sh.out
+	echo > $i/kvm-test-1-run-qemu.sh.out
+	export TORTURE_AFFINITY=
+	${affinity_export[$i]}
 	kvm-test-1-run-qemu.sh $i >> $i/kvm-test-1-run-qemu.sh.out 2>&1 &
 done
 for i in $runfiles
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run.sh b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run.sh
index 957800c9ffba..1a223f221e7f 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run.sh
@@ -207,6 +207,10 @@ echo "# TORTURE_JITTER_START=\"$TORTURE_JITTER_START\"" >> $resdir/qemu-cmd
 echo "# TORTURE_JITTER_STOP=\"$TORTURE_JITTER_STOP\"" >> $resdir/qemu-cmd
 echo "# TORTURE_TRUST_MAKE=\"$TORTURE_TRUST_MAKE\"; export TORTURE_TRUST_MAKE" >> $resdir/qemu-cmd
 echo "# TORTURE_CPU_COUNT=$cpu_count" >> $resdir/qemu-cmd
+if test -n "$TORTURE_NO_AFFINITY"
+then
+	echo "# TORTURE_NO_AFFINITY=$TORTURE_NO_AFFINITY" >> $resdir/qemu-cmd
+fi
 
 if test -n "$TORTURE_BUILDONLY"
 then
diff --git a/tools/testing/selftests/rcutorture/bin/kvm.sh b/tools/testing/selftests/rcutorture/bin/kvm.sh
index 86dd5c131d22..7ad6aa393665 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm.sh
@@ -487,8 +487,8 @@ echo $scriptname $args >> $resdir/$ds/log
 echo ${TORTURE_SUITE} > $resdir/$ds/torture_suite
 mktestid.sh $resdir/$ds
 ___EOF___
-kvm-assign-cpus.sh /sys/devices/system/node > $T/cpuarray.awk
-kvm-get-cpus-script.sh $T/cpuarray.awk $T/dumpbatches.awk
+kvm-assign-cpus.sh /sys/devices/system/node > $T/cpuarray.awk || exit $?
+kvm-get-cpus-script.sh $T/cpuarray.awk $T/dumpbatches.awk || exit $?
 cat << '___EOF___' >> $T/dumpbatches.awk
 BEGIN {
 	i = 0;
@@ -534,7 +534,7 @@ function dump(first, pastlast, batchnum,  affinitylist)
 		print "mkdir " rd cfr[jn] " || :";
 		print "touch " builddir ".wait";
 		affinitylist = "";
-		if (gotcpus()) {
+		if (no_affinity == "" && gotcpus()) {
 			affinitylist = nextcpus(cpusr[jn]);
 		}
 		if (affinitylist ~ /^[0-9,-][0-9,-]*$/)
@@ -620,17 +620,19 @@ END {
 		dump(first, i, batchnum);
 }
 ___EOF___
-awk < $T/cfgcpu.pack \
+# The CPU selection helper uses GNU awk arrays of arrays.
+gawk < $T/cfgcpu.pack \
 	-v TORTURE_BUILDONLY="$TORTURE_BUILDONLY" \
 	-v CONFIGDIR="$CONFIGFRAG/" \
 	-v RCUTORTURE="$RCUTORTURE" \
 	-v ncpus=$cpus \
+	-v no_affinity="$TORTURE_NO_AFFINITY" \
 	-v jitter="$jitter" \
 	-v rd=$resdir/$ds/ \
 	-v dur=$dur \
 	-v TORTURE_QEMU_ARG="$TORTURE_QEMU_ARG" \
 	-v TORTURE_BOOTARGS="$TORTURE_BOOTARGS" \
-	-f $T/dumpbatches.awk >> $T/script
+	-f $T/dumpbatches.awk >> $T/script || exit $?
 echo kvm-end-run-stats.sh "$resdir/$ds" "$starttime" >> $T/script
 
 # Extract the tests and their batches from the script.
-- 
2.43.0

