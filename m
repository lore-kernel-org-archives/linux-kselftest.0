Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278586;
	b=xW7ugnJ7YLFlG/dhKUo4bbYLwKnkmQUNBc0/F378nX2R6lMimh0fkySujYpsgq6+VAIa
	 wwXwEwybPFzq/W3UH8BeK8c3ZmPDuXIdq/n5Oc/t6N7QGaOQVYctggXfWnG+4lkjHl6HD
	 cag+nPYg1mC3oGMyAKgEjH+L6fgCm8Y6+Rnr0+HFFeJ57DdaX7zp+Y02cMAPJ+OXRkN3B
	 x0BIThuAkjJqWLPFHRwfB3j2S67D+xGFvt186bzl/sk8kljDUJ2r0zwFNBowKpFp78FhS
	 x4cL3oxjUP8Ki+FG2/yi/6eLLBDXoZw8LtAmz+XGliCRsyOlxoB/Tbq2BhukalDNj3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h5h6/NV/Ma3NDZ4A2YDDcn2dcnUrmXkKkWUIDeC5NqM=;
	b=nHvVNeRgD+PG8Ihh4GJnOeT4oytJ8kPCx7mO1fxRCIAJbhYO8sixDPH5iAE7/WnhVpna
	 NfBEaT+WDfBQtwHFmqXu5mQv/9NAH1mgEnUeRbgHnA+MzvbTaVbovCc0Fwrr3Kv2rVwbu
	 TpfQP0//t8M2GlNutGRgrDwu1zVguWiYAWpkIa/aSP9HhHUsByEnvy9c6XAbzrl4KiGAq
	 QjBMIJf/nQuyuzUEs07CbjcNd/KWG8Ga2QmIr0ncJhyVL8LUsjX7Rx/Fvbm/qCy/2BnQ8
	 Cb2pVHYScI57RsZ2CxxQfXtvRPvke/NSMoItJjuCNyHd5nXllQkBLMdaetIXoUHPtuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQgFnorC;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C63606A321
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 09:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81C63606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQgFnorC
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f776e574d7so35189895ad.2
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 01:49:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278585; x=1798883385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h5h6/NV/Ma3NDZ4A2YDDcn2dcnUrmXkKkWUIDeC5NqM=;
        b=SQgFnorCbZGvDdrrCzg4sipGKfeSWZFutrirIi8ppOR9BROIMZZlMzQytVUU1twSGd
         aTT+CxMQglHNxuoorw4f3/fFDcFMiu+IbkibpFjFojSzCM60f/2wRs811mDBUs7G7a0V
         RT48v5d2+NEbikVa9EifcwyCp4ifudZp60bRLLuFZmvhaE09fUEPFAzAc0fspeLRR3Mb
         8BmuJrPSgxIEqdbRNxjkGRbmVqmXzFy9AH3Z6Th4yeD0S0gFZc7zh8RUL5xrr1EWyjE4
         w8E7zl8d2qYjz3xb1CgPRYlbyyXeewR7awXMNcsIVvXbJCyG5OK9nmhqbV0T5wQQq7Dk
         t7wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278585; x=1798883385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h5h6/NV/Ma3NDZ4A2YDDcn2dcnUrmXkKkWUIDeC5NqM=;
        b=PwXmd2/LExKHIo+FD1oxWaoYxOT7bjlDTHWRpXAahusbHgpkEfFQ8joUoQxBpzSiKO
         SS5Afkj3pdfXeYioHOxZ88xqOEdM2bREU4fizggmHae/YRgIOBmEG4zpbG0v9xUS/syJ
         0soJTyDqWNrzv8es626RG0+TKlSXqY2ZvWAgttq5Q7c4vLNCkGIrbVFS5xkCFx3I5kM3
         Ro7+gXcLgC2Didw4UoLTLltf+EWVHPhUoUrQ1DNAxCc2DT1kxkQDrnD6LUx1L+5LWVAX
         YiUlVx4ROPA88ZfZG+D+eITpX/a3wfHQ821/5zFHohJQRqQl158v6itKVqItg9ZuWeI2
         jdHg==
X-Forwarded-Encrypted: i=1; AL+hErFjY9Wo77wAqGridzevwbFzBZm25UI4ABuxlztqPjo2G9PJNYG6L9waO4olW9NulCZbXciVsammB0jEn0dGyRg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnxza7dJVcIgsUgLRe/lr0U6GRTwom1RiF+rsO43iVeDbEx9Ny
	2JxgPpedNJxZj9Y1YBdhe1pNIpwcHVj/uBlFfIxG2B69+6oHLTIKLPL4
X-Gm-Gg: AZFdTZfO71cMh0v4mPQgAZeLJ2VflNzQ0Cki6mYs/C2SB4AdjS3BlK33b5Yv5IYxz3D
	E5jjC3OePfu9B1Oicx+bCyIsosz6IDi4DTuqhimEG74o9roVVH3jBhqNQIIaRTsNIYvqDbIaL9B
	Y0/NAghR3v3MR3tFWE4Xvqwf1vwdwgRjT97LQrhXVH5O6or74Xb5R1swwFdvpZ5TTRVQ08rYZdB
	/+RJiomFtFyhldlt7rtFCglKygstQzEQab6YYeNdZngrZATY2lPDBkde8ndgd9XjMi4Sg4fZJLE
	+dNvpsF+f4SjlyuKoSv20NCkv5E6FlsDoAB8wgYGrj5QsyqdZVv1xtZEXNFz0qB84ZiIPvXy1qb
	LEdHX98lNDBQvW+45pdab9qSBWv7V1m6NGCVKCxNJ0amDd+IauPPG2O9jVqAID2YLDQOXVBmg/B
	9YYZuF4YoRc/XFG1kONjRciFxQDH2DJ3QJIwHkOt3vK8tD2SPQPkwAg/XsugYkL47oHo8843cZ/
	bmZapi+BFkuv0WVGbMfxtE2dktaTBwTtenK3Qc5KIR+f0aAdUtJfKtocQjFwuJpl9qXpTE2q6hY
	AqcduBS9Na9mhqY5Ff7dLm/B7faHPU1v9l8yHt7ZdHatAuOjnLqyABeuWj/iUeTOGke0lcRvQlf
	Q+IdcYUrNVvMSYWd3gYfhUpMIkr1GYVyM06KiFtDOhLGVK/7hGAycWcnJk1paMqih
X-Received: by 2002:a17:903:2284:b0:2f6:82:fb9d with SMTP id d9443c01a7336-2f771d4aa4fmr123199295ad.1.1798278584910;
        Sat, 26 Dec 2026 01:49:44 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:44 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: "Paul E . McKenney" <paulmck@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Josh Triplett <josh@joshtriplett.org>,
	Joel Fernandes <jfern@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v3 15/17] rcutorture: Test NMI console-log boundaries
Date: Sat, 26 Dec 2026 17:48:03 +0800
Message-ID: <20261226094805.1081268-13-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226091355.1070781-1-kunwu.chan@gmail.com>
References: <20261226091355.1070781-1-kunwu.chan@gmail.com>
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

Console logs can drop records, duplicate results or split lines.
Verify that the checker requires one complete NMI coverage summary
before the matching successful test result.  Reject logs that report
dropped printk records or duplicate test results.  Accept a split
periodic histogram when the final summary and result are intact.
Check malformed summary markers, including one followed by a valid
record. Also check successful runs with syslog-prefixed records.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2:
  - Test syslog-prefixed records and malformed summary markers.

 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 68 +++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
index 30cb68094e296..84f9aa3a3e820 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -117,6 +117,74 @@ srcud-torture: NMI coverage: reads=$exact_count samples=$next_count too-old=0 ca
 srcud-torture:--- End of test: SUCCESS
 EOF
 
+check duplicate-test-result 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+srcud-torture:--- End of test: SUCCESS
+EOF
+check incomplete-run 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+EOF
+check failed-run 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: FAILURE
+EOF
+check missing-final-summary 1 both <<'EOF'
+srcud-torture: rtc: 1234 ver: 1 nmi-calls: 2 nmi-cbs: 2 nmi-reads: 3
+srcud-torture: NMI Reader Pipe: 2 1 0 0 0 0 0 0 0 0 0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check duplicate-final-summary 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check missing-summary-separator-then-valid 1 both <<'EOF'
+<1>[   5.000000][    T1] srcud-torture: NMI coverage:reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check missing-summary-colon 1 both <<'EOF'
+srcud-torture: NMI coverage reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check bad-summary-marker 1 both <<'EOF'
+srcud-torture: NMI coverage:garbage reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check valid-summary-after-malformed-summary 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=broken samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check summary-after-success 1 both <<'EOF'
+srcud-torture:--- End of test: SUCCESS
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+EOF
+check different-flavor-success 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+rcu-torture:--- End of test: SUCCESS
+EOF
+check printk-records-dropped 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+** 3 printk messages dropped **
+srcud-torture:--- End of test: SUCCESS
+EOF
+check syslog-prefix 0 both <<'EOF'
+<1>[  6.000001][  T1] srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+<1>[  6.000002][  T1] srcud-torture:--- End of test: SUCCESS: nreaders=4
+EOF
+check split-periodic-pipe 0 both < <(printf '%s %s\r\n' \
+	'[    5.000000][    T1]' \
+	'srcud-torture: rtc: 1234 ver: 1 nmi-calls: 2 nmi-cbs: 1 nmi-reads: 3' \
+	'[    5.000001][    T1]' 'srcud-torture: NMI Reader Pipe: 2 1 0 0 0' \
+	'[    5.000002][    C1]' 'other kernel message' \
+	'[    5.000003][    T1]' '0 0 0 0 0 0' \
+	'[    6.000000][    T1]' 'rcu_torture_cleanup: Invoking srcu_barrier().' \
+	'[    6.000001][    T1]' \
+	'srcud-torture: NMI coverage: reads=6 samples=6 too-old=0 calls=2 callbacks=2' \
+	'[    6.000002][    T1]' 'srcud-torture:--- End of test: SUCCESS: nreaders=4')
+
 if test "$nfailed" -ne 0
 then
 	exit 1
-- 
2.43.0
