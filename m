Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=63.250.43.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836752;
	b=OtuhgbAI85bKT2IOzN+yMwZT3hL8ttZ6CH/ZmP+uufZH+XhTtFemTO+LkD0uyvui12IP
	 Ua/ZMePU8CoWezn7ZAyzI3YK4Z7daTD8QroQjpt2PBfm/rbr2LAt7rLxg5IKQ4sJo5W5C
	 p3OwgAJMSYEZS0jPHcyJzg3CPrYOkGEjZKnyJEk+U85BEWS8/S3sxNlKQyw11ua3DCs/z
	 ECiUnlmMjR1f7kRf/TBADvlkxXb3JaiEnXWVzxppopzepbq+75bRLfGps4PbHb7Da2KzD
	 +ghsiZ72XLFYfE2ybZy0Kr4tgwzHz8wM8m2Ux0Kof06uWOpPp6m2hvQoHabKZP2h/Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836752;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=M/UXX3s4yf+00P2X6t1V2S1AnYmZd5l13ewAGuwZ1aE=;
	b=qh7HuWJLHM1bmml4nL4wn+vP0nvMW6tjBV4RnwSCO6HwCyaCEGIbX+7Dj4eZ8TnIk5wF
	 81MCIMtn/ofArwauDOgBUbW96d988PowVQV0oM9YSYE/W3hH8mT+JnYkOT0JfodUpEB7v
	 5M3TxVjgN6kKguOv4AKT/c2Zb52TFkWlyaLq5mqPxiCiSiCTfDPb91XOtDTc813aQcvSQ
	 OlFn6+IpG+sNuqL+5SDXRPPb0AD8Du+pkEVQwP1ue+ZsMZSxvCJZAGoI0tIGfKNB82n8r
	 xCjrPBj/QbPTnCEtKpecbBNORpKDW2fFRckWNapIDwXql9TWEvxD2ZKQXfI00+D+0IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=nI8PlxLY;
	arc=none smtp.remote-ip=63.250.43.110
Received: from out-2uec-a110.jellyfish.systems (out-2uec-a110.jellyfish.systems [63.250.43.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D13B7606A684
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 20:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D13B7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=nI8PlxLY
Received: from tychen.cc (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4k1GG26FG3z8sWP;
	Fri, 01 Jan 2027 20:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1798836733;
	bh=M/UXX3s4yf+00P2X6t1V2S1AnYmZd5l13ewAGuwZ1aE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=nI8PlxLYPc+uQhgWI+CldW4maqQ2RpxTBIQ7R54cjrrgZ2Dx84UiMkwArPuLHacHY
	 ypkLiZDvHulCidw/x3zjzey9bTH+mEt3bIXwCeX/u9WtE5J4DCsdz79D4we9Uz7JdV
	 7L/xqOOevwl/C326ytGsSp+ZjwXYSCLUtYSdM8gH1nz84iT8qAW/0Ab1JCKhP3AymL
	 XMwOoa5i/iIrPP/CRELUhFyIhcKJZrZux/s/G11T/U+Gq3ArQSkzxPhRgKMsOwb3YK
	 8UTKhjAL8gU/prA7sKKieQVBRAKdw+3V0gGVPlp/9+lJSvoCigu/Tf6aANPBa57VPY
	 jcFGmRQ4ltWIQ==
From: Tianyi Chen <hi@tychen.cc>
To: Shuah Khan <shuah@kernel.org>
Cc: Tianyi Chen <hi@tychen.cc>,
	linux-kselftest@vger.kernel.org,
	Petteri Aimonen <jpa@git.mail.kapsi.fi>
Subject: [PATCH v1 2/2] selftests/fpu: Wait for each worker before unloading test_fpu
Date: Sat,  2 Jan 2027 05:51:49 +0900
Message-ID: <20270101205149.427665-3-hi@tychen.cc>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101205149.427665-1-hi@tychen.cc>
References: <20270101205149.427665-1-hi@tychen.cc>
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
X-Envelope-From: hi@tychen.cc

run_test_fpu.sh returns the status of rmmod even if a worker failed.
It can also unload the module before the last worker opens the file.

Wait for every PID in each iteration and stop after a failed batch.
Only undo the setup the script did itself.

Fixes: 4185b3b92792 ("selftests/fpu: Add an FPU selftest")
Signed-off-by: Tianyi Chen <hi@tychen.cc>
---
 tools/testing/selftests/fpu/run_test_fpu.sh | 73 +++++++++++++--------
 1 file changed, 45 insertions(+), 28 deletions(-)

diff --git a/tools/testing/selftests/fpu/run_test_fpu.sh b/tools/testing/selftests/fpu/run_test_fpu.sh
index d77be93ec..4f6d027fc 100755
--- a/tools/testing/selftests/fpu/run_test_fpu.sh
+++ b/tools/testing/selftests/fpu/run_test_fpu.sh
@@ -3,44 +3,61 @@
 #
 # Load kernel module for FPU tests
 
-uid=$(id -u)
-if [ $uid -ne 0 ]; then
+ksft_skip=4
+test_file=/sys/kernel/debug/selftest_helpers/test_fpu
+loaded=0
+mounted=0
+
+if (( EUID != 0 )); then
 	echo "$0: Must be run as root"
-	exit 1
+	exit "$ksft_skip"
 fi
 
-if ! which modprobe > /dev/null 2>&1; then
-	echo "$0: You need modprobe installed"
-        exit 4
-fi
+cleanup()
+{
+	local ret=$?
 
-if ! modinfo test_fpu > /dev/null 2>&1; then
-	echo "$0: You must have the following enabled in your kernel:"
-	echo "CONFIG_TEST_FPU=m"
-	exit 4
-fi
+	# A signal may have interrupted a batch.
+	wait
+	if (( loaded )); then
+		rmmod test_fpu || ret=1
+	fi
+	if (( mounted )); then
+		umount /sys/kernel/debug || ret=1
+	fi
+	exit "$ret"
+}
+trap cleanup EXIT
 
-NR_CPUS=$(getconf _NPROCESSORS_ONLN)
-if [ ! $NR_CPUS ]; then
-	NR_CPUS=1
+if ! grep -qs ' /sys/kernel/debug debugfs ' /proc/mounts; then
+	mount -t debugfs none /sys/kernel/debug || exit "$ksft_skip"
+	mounted=1
 fi
 
-modprobe test_fpu
-
-if [ ! -e /sys/kernel/debug/selftest_helpers/test_fpu ]; then
-	mount -t debugfs none /sys/kernel/debug
+if [[ ! -e $test_file && ! -d /sys/module/test_fpu ]]; then
+	modprobe test_fpu || exit "$ksft_skip"
+	loaded=1
+fi
 
-	if [ ! -e /sys/kernel/debug/selftest_helpers/test_fpu ]; then
-		echo "$0: Error mounting debugfs"
-		exit 4
-	fi
+if [[ ! -r $test_file ]]; then
+	echo "$0: Cannot access $test_file"
+	exit "$ksft_skip"
 fi
 
-echo "Running 1000 iterations on all CPUs... "
-for i in $(seq 1 1000); do
-	for c in $(seq 1 $NR_CPUS); do
+cpus=$(getconf _NPROCESSORS_ONLN)
+(( cpus > 0 )) || cpus=1
+echo "Running 1000 iterations with $cpus workers each..."
+
+ret=0
+for ((i = 0; i < 1000; i++)); do
+	pids=()
+	for ((c = 0; c < cpus; c++)); do
 		./test_fpu &
+		pids+=("$!")
 	done
-done
 
-rmmod test_fpu
+	for pid in "${pids[@]}"; do
+		wait "$pid" || ret=1
+	done
+	(( ret == 0 )) || exit 1
+done
-- 
2.98.0

