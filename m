Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278573;
	b=bBTl0grhM0tyaozk7eXuzX+SoOpX4b23/zrR396NS9rtRusjEdGWrzIun2KnPexvOx8R
	 P/Ve/puU948vT053my5P7rWprRzrTnMB7upp6dDSVlrleYmB2WyzqW4n9vklLi+K552Aw
	 +IlZ1bHRfgpeYLi7rQpbOemhjhmD1E/UrHLXqhl2E8E60OAyePunpmNG5ewoSg967Rjtn
	 ruF5+O8BkzWjb7fHqaaktHCfOkSrumzkIML2lJP6ui6wcW8abiDVvOaMQdXFnOFcGgtD+
	 VJQfSSqSgvsm4Xmd6+jqFtnoYGm7uJbZqV9RCnbi70/wCy13ku3n+2cW5o0nYPDiPVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VDfiDj6wi0jRUi7Cu18lSSexZNTTuyKAo1TKfn7OxL8=;
	b=V5+HKnqxXszvquI3NlDKNgRSFH9xM8s4YJyMFpoP6N/fa7+ECKIiylNJwZt1HH8Jtepu
	 tTcnMYUUIlSGxMEO8mrBXlxXZ/lvi2eFSGK6TVqXz1vfFr0mntnVoX5NHCSSsq3IaCj2g
	 o13vGNdRZ4oTeZsYkLPdrd74yi5B/GimnVhfhKjkVSAcZJMM9PpHO9vxj3wOOHUTYyU/9
	 n8mG34D6yyswN51EjkkOkbqVEKIHkwY2r6kspNZFU63Ob2cesv4KOkrMclPb9S9Jhr4vE
	 b07dwBtrMzD9Xla2Ltvo2rkdfyUWzVbPYMEKb+FX4vU8vMUeNGYE7LBdEaQfhcxOV9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q9+hA/PQ";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63988606A322
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 09:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63988606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q9+hA/PQ
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f59c999af7so28730395ad.2
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 01:49:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278573; x=1798883373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDfiDj6wi0jRUi7Cu18lSSexZNTTuyKAo1TKfn7OxL8=;
        b=Q9+hA/PQ8EqtON77ootE4HWa1pbOYMlYC58WrStv1vTW4lW8/rzTxxLSw+6thZBT4p
         +Sms3BTfeZrJMYUtUiWOSLuNc/Q1dlJhwf+MtoF94N2eGQnb7wo/gaJMbC3rWH2nksG5
         mXV+NXxUQUwdIHzZAGjQxtlAlh+/KX8/Adnl/VWukb2gUHNCmmVcu6RFXV+d2piqVa0S
         d/+y/5vP3DgRq0bNV0M0SEEp3FQY1GQHe4T/nL/y+XmdxoAVJ1VptYKe/8zuoOF25M7K
         0vfD1ZezBVvIosz/NJVMyQkLe6SLJ2M2U8ul0a+OGf+NcoznNJQeGcblTouHUdlCm4QU
         E+/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278573; x=1798883373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VDfiDj6wi0jRUi7Cu18lSSexZNTTuyKAo1TKfn7OxL8=;
        b=wvMHsZ2CGAlrQwsHHcTTiC4Uvm9RAL5WeYJ166fdMmw8xd/NfBqblvTlxkbOxKi3pZ
         TKI+hAUbLjUGgc1CtgvSYe5NO7zoqBqxIpZg6pnoRNRJsZwmG8MeT66njswmZqd/LWeq
         b+lxmI2mCjl5sQkSZwXmKXJxC5WE/F3C4HxitG6b306rsTqSLxf4PEN6WD+5xIl3Ni+x
         YOyabfn99b0aRCx2farswV5WArLk6aHOKhrsuNwZzd9P7jeDz5ZkdRwlngnDL8D1vTqd
         g7sJ5CHsgIviUFG+YyaZdybcLx3UxVYDKo5955QaUUphfPhmJ+iHTXW0zC6W0uwDmYYs
         ylqg==
X-Forwarded-Encrypted: i=1; AL+hErFKUt1PqKo+yF2nmSqxx8MYfCCVxQc42lql/uhNtRSsLnVGKcAFOmrbRRgJA4OQwXWinK2RjgH+DKP7OmEgntU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpMhWoufsy1YpemuFn9554YVML4oO3rhV80XO8o7log/LOs3ho
	rG7hvnbBsXeb7mRXTGCFoqZVy2OFk10slgYKaD0kso8JKokk8EKVMO2W
X-Gm-Gg: AZFdTZcw5/J9HC0AYaRE59Mi3dlqq/qdR1ObkAylNrbNkFux8MS2kPLSA6UZOvzTTBM
	B7MYQksjWNmhvdXwKE7ZmMldHhXhytq/B+fA7x5GRRCyP3udXNMixV2Fl6ORmPkSaAvdsUlUPsu
	tNUbI4BydDq8aIh8xwNWr5cNHJBup5q8q4IIxouBWTE7/5nl92Vt9N/ra9Zs9gezlRId0F859q6
	AcJ3wtjAchyNB9b9ZnUjlrswVIBVlm5Ut29HuSLFUFxpohb57rjaTkcpdN8qcUdQly7OkX2snxz
	jDFeTh7FrQAzeViqLplGLTx/JB27sn8rTdvF3Y9u3lGU2FIlJtERoiWOzrkH/3WjXrLk9Eh9TGZ
	DDHQ1PCveAZx0llRM87Gn1315NxmkoGWH9EzfTiObwneZG9CU0f5vcU/pUUG7PAJ9QQckhgRkN4
	IAurCjquDrR0uAMcP1eeM6A65oWvygE6V+UfK9AZu6gGtjNyPjtw5YJduJWO28RfdlDzVjQL5wg
	z28zzOJbpXq9UXeSI7YF12VR/GFMxo0BvYIa+C+A+OiSgA2QOIYIrTlQfGSxqwChDCJnzfHN2f1
	ZrNTXg0TK0Nekyu3aRfeZQVQon6ziMHrFm/Q48sRIoOu5mCI/EWFzS1X7om1D3lq6zrhpws1zv5
	NltNVSgE94a29VdcU5YkN8EpRAneluj5qIBzr0tu+B7t0AbIMkpTxdTp6efjN+FSA
X-Received: by 2002:a17:902:f687:b0:2f4:984d:5746 with SMTP id d9443c01a7336-2f7720fd602mr121862705ad.8.1798278572669;
        Sat, 26 Dec 2026 01:49:32 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:32 -0800 (PST)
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
Subject: [PATCH v3 13/17] rcutorture: Test NMI coverage result classification
Date: Sat, 26 Dec 2026 17:48:01 +0800
Message-ID: <20261226094805.1081268-11-kunwu.chan@gmail.com>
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

Test the NMI checker against synthetic console logs in readers, calls
and both modes. Cover unexercised paths, readers that
did not sample an object, too-old object samples and callback counts
that disagree after cleanup.

Stop if the test cannot write a fixture or open its output file.
Either failure can otherwise look like an expected checker failure.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v3
  - Handle an empty TMPDIR or one starting with a dash, matching the
    writer-progress selftest.

Changes in v2
  - Abort if writing a fixture or opening the checker output fails.

 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 83 +++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
new file mode 100755
index 0000000000000..6d170bd64e096
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -0,0 +1,83 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+# Run the NMI coverage checker against synthetic console logs.
+# Usage: kvm-recheck-nmi-test.sh
+#
+# Author: Kunwu Chan <kunwu.chan@gmail.com>
+
+bindir="$(dirname "$0")"
+t="$(mktemp -d -- "${TMPDIR:-/tmp}/kvm-recheck-nmi-test.XXXXXX")" || exit 1
+trap 'rm -rf -- "$t"' EXIT
+nfailed=0
+ntested=0
+
+check () {
+	local name="$1" expected="$2" mode="$3" actual output_fd
+	ntested=$((ntested + 1))
+	cat > "$t/console.log" || exit 1
+	exec {output_fd}> "$t/output" || exit 1
+	bash "$bindir/kvm-recheck-nmi.sh" "$t" "$mode" >&"$output_fd" 2>&1
+	actual=$?
+	exec {output_fd}>&-
+	if test "$actual" -ne "$expected"
+	then
+		echo "FAIL: $name returned $actual, expected $expected"
+		cat "$t/output"
+		nfailed=$((nfailed + 1))
+	fi
+}
+
+check covered 0 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check no-nmi 4 both <<'EOF'
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=0 callbacks=0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check callbacks-only-not-readers 4 both <<'EOF'
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check readers-only-not-callbacks 4 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check no-object-sample 4 readers <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=0 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check readers-only 0 readers <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check callbacks-only 0 calls <<'EOF'
+rcu-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=2 callbacks=2
+rcu-torture:--- End of test: SUCCESS
+EOF
+check too-old 1 readers <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=1 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check too-old-in-calls-mode 1 calls <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=1 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check missing-callback 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=1
+srcud-torture:--- End of test: SUCCESS
+EOF
+check missing-callback-without-readers 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=2 callbacks=1
+srcud-torture:--- End of test: SUCCESS
+EOF
+check excess-callback 1 calls <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=1
+srcud-torture:--- End of test: SUCCESS
+EOF
+
+if test "$nfailed" -ne 0
+then
+	exit 1
+fi
+echo "PASS: $ntested NMI coverage checker cases"
-- 
2.43.0
