Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798405473;
	b=e7C+Twj5su5EEnO4RHjIdILsKdehwbMu3YjMElLM/9OzhPdROJpsyMIGjTvy4/gA10jN
	 ULydJ3koY54DIaYJEsxKbHfP+7RNaYLJfPEh1xvUv9Fnlr4qucppsqDZjsK5JubamfXWj
	 NMJ6XxlMifQS2FrptI4EgWv9p6UpVcJEOFfAjNtMCmC6quXigdk1VYJFjv9Yzbd3deTvB
	 H7G/B59sA61dkzZZbuZn7J9Jr0/4DmplPAD9RqfkiRbFWmK/xYJJw1kUBXrS0Vi12pc5q
	 plE1acCGJFrzpdhaNemBvqZ4HijaePrXeJR8qoTjwHWaDk7HQjKlvefiL++70/36zDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405473;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bbpjL8nZESSAj8n8mKvujuwOIPUqh3Ovmlat3SW4KiE=;
	b=e6+GDFygMRKsTQ7mH8HczIJ0pr/PedudtW4FSLNPYBs6Ztk7rsKNko+2MeZ//HCpUFCG
	 qpcbAZ9RrOo1f/jMX/eTqzamoe+FM4BZSzhPR8WnSCybejYjB1oieGpc7u+sqA/G/+kyL
	 zgpAhCtg3H4Ak/rJ1JVCBziHBJ9uiS4g/rqxYRwvFdwYIj/ON7Y1lTIyExBF6ACvNTQzD
	 OeeATqZrCdu4bWCR4lOXST+/gT+Vwd4XienqD80TXVQqXnE8r4n2P9vj49wiJ4QZXLap4
	 558ueIHg7ziT/+GtVtw372p11evC1ablhR8N4zayfK42SspQYx6M7ehekqSkXLUHYiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFf+Ur1T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBAE0606A31F;
	Sun, 27 Dec 2026 21:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFf+Ur1T
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798405473;
	b=pIQKnCe1UTMQbdyaNSXO8byk/vKPRhgSmFL3yXYUEiQhq5uwhBtByShpaL+oPBbIs1PL
	 neSRPVRFBtTt9X2s47QtqROvr/bFIHnLcZ56UsjK7IeHsRV4MUN+/HPOjdkb00vH0pNh7
	 uBV8r4iyd7R0aMK/31v68+cTl3MsnSJrpRqINo8R6ejkTtft6pKiIXrF4xemZgmkBrJch
	 4FnqT2JLBvwn4xAdWsXQCvMCTzDwf+ZmUubcPI0eymP5LrO4/ZWCS1ORdl/AcZcT813WT
	 hC7oknmZbxcLIfe0LOXJ8GH9Qy0UM/SO7aADUweHK/QFS3TT5iHqqKQXfHSiltHhHJw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798405473;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bbpjL8nZESSAj8n8mKvujuwOIPUqh3Ovmlat3SW4KiE=;
	b=duEIJZQHqi67YNG25R1xg0uYjyMdFQm16KMPCDlT73Y9ilzt43NeP0xRJZ7RNPp7ZQoX
	 EgLoBZy31AJvR/FydwKl4H3bE54mz/wQq02iacednwk6NDxrJWrQbOsLf43WgyUSajXId
	 7UVrCBVTXIzciCvY574pdz4wkOmTJvI9uE9j2hocZavZBWuwyoMLikRYlYLlN8csJZiYx
	 IZum2ibVbLY3uAqjwqVQ9hCFLR+5MpkLk9Bi6fpgtloeNzduKbOCtWUfXq70GWb6a6FBA
	 aSxqLiJt/iNvKLisbaw3qqYXCMKN1s/WomExYrZHt5Mn4/QpFFIRe01jWJZaHX5H9qw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 685011F000DA;
	Sun, 27 Dec 2026 21:04:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798405473;
	bh=bbpjL8nZESSAj8n8mKvujuwOIPUqh3Ovmlat3SW4KiE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=IFf+Ur1TkK60aT1kGH9YPnONhaIlYTlxyAxgvd4X2ub62rLckwNIXvRK2ZluaMIC6
	 jf9RX87/BJdXH6P33sg1UtOkP2rcsJ738n2Qc5e/SbWinbrrOuZtGYtGUQJZo6qgBR
	 le9NJZdWzXqjyU54bXHJ7vOO8XZz2dt9FA7097H3OalsFKxKYl2Rrw7Zq2aJJqFmyN
	 IO3YHuBeiCkwZ9kKkcvekkj+0Bagx8qVg/6FrpqoWESISzTt5o4ymlOLfnCHeGTV1A
	 r0LMyLeJ1nuO2JjuAzmK9s0gmSr0gp4EIbXPI92i2ob2eMyyIrIRQ/83GWkwjGiIF3
	 /sQdIHirUgHwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B9A82581CF;
	Sun, 27 Dec 2026 21:04:31 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 14:04:24 -0700
Subject: [PATCH] selftests/dynamic_debug: add kselftest script for core
 query parsing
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
Message-Id: <20261227-dd-selftest-v1-v1-1-98a789de98bb@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AEqhNcpXShTQTO1CsZESE4
 N0F3wFeh0lTMWTqaLKr6X9BJj8QPt9pmYW1IBOCC6MP4cmlsMmvbmIb755TrDEm9xDnEwbC2qT
 qcYev93leiNHPfmAAAAA=
X-Change-ID: 20261227-dd-selftest-v1-98f88905e019
To: Shuah Khan <shuah@kernel.org>, Jason Baron <jbaron@akamai.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798405471; l=19057;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=LPSxvgCgcCOsiLIfxc+hYRF5RzwnfeNJevxqZfQGZWQ=;
 b=kpgjz3GCjBMMUMq9/gGKMeTkhGUzGWXx7SYfVyaozWBYOb0z25yEABZ67/wEf5Xjr6vond6T/
 tjjN7klrqBPBlStgDmsAFaYfTog5jHV3stoR0T4Ohze+wLmZZffR44I
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

Add a standalone kselftest under tools/testing/selftests/dynamic_debug/
covering dynamic_debug query parsing, built-in control updates, and
numeric classmap module params.  Wired into
tools/testing/selftests/Makefile and MAINTAINERS.

What runs under each config:

1. No control file (or missing tools / non-root / unreadable dmesg):
   skips the whole script with KSFT_SKIP (exit 4).

2. Control file present (DYNAMIC_DEBUG_CORE=y):
   - ft_grammar_ok: dummy +_ writes; checks exit code 0 only.
   - ft_grammar_errs: invalid writes; checks non-zero exit code and
     expected pr_err() substring in dmesg (skips substring check when
     /dev/kmsg is unavailable or markers are lost).

3. Built-in callsites present (DYNAMIC_DEBUG=y):
   - ft_builtin_queries: backs up and toggles kernel/params.c flags
     (=_, =p, +lfmt, -lfmt, =_), verifies control flags and that sites
     outside kernel/params.c are unchanged, and restores original flags
     on exit (does not trigger kernel/params.c pr_debug() prints).

4. TEST_DYNAMIC_DEBUG=m (with MODULES=y) or TEST_DYNAMIC_DEBUG=y:
   - ft_test_module: toggles the numeric classmap params only
     (p_disjoint_bits and p_level_num), verifies class flags in
     control, and triggers do_prints to verify enabled pr_debug()
     messages appear in dmesg and disabled ones do not (skips when
     /dev/kmsg is unavailable or markers are lost).  Unloads the module
     on exit if loaded by the test and unloadable (MODULE_UNLOAD=y);
     otherwise restores saved params and control flags.  Skips cleanly
     when unavailable.

Saves and restores dynamic_debug.verbose across the run.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 MAINTAINERS                                        |   1 +
 tools/testing/selftests/Makefile                   |   1 +
 tools/testing/selftests/dynamic_debug/Makefile     |   4 +
 tools/testing/selftests/dynamic_debug/config       |   7 +
 .../selftests/dynamic_debug/dyndbg_selftest.sh     | 524 +++++++++++++++++++++
 5 files changed, 537 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index f5e41ccacbdb..de4162fee45f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9578,6 +9578,7 @@ S:	Maintained
 F:	include/linux/dynamic_debug.h
 F:	lib/dynamic_debug.c
 F:	lib/test_dynamic_debug.c
+F:	tools/testing/selftests/dynamic_debug/
 
 DYNAMIC INTERRUPT MODERATION
 M:	Tal Gilboa <talgi@nvidia.com>
diff --git a/tools/testing/selftests/Makefile b/tools/testing/selftests/Makefile
index e8765033c27f..9ac4579e60fb 100644
--- a/tools/testing/selftests/Makefile
+++ b/tools/testing/selftests/Makefile
@@ -30,6 +30,7 @@ TARGETS += drivers/net/team
 TARGETS += drivers/net/virtio_net
 TARGETS += drivers/platform/x86/intel/ifs
 TARGETS += dt
+TARGETS += dynamic_debug
 TARGETS += efivarfs
 TARGETS += exec
 TARGETS += fchmodat2
diff --git a/tools/testing/selftests/dynamic_debug/Makefile b/tools/testing/selftests/dynamic_debug/Makefile
new file mode 100644
index 000000000000..a8dd0cfae89d
--- /dev/null
+++ b/tools/testing/selftests/dynamic_debug/Makefile
@@ -0,0 +1,4 @@
+# SPDX-License-Identifier: GPL-2.0
+TEST_PROGS := dyndbg_selftest.sh
+
+include ../lib.mk
diff --git a/tools/testing/selftests/dynamic_debug/config b/tools/testing/selftests/dynamic_debug/config
new file mode 100644
index 000000000000..21e755378de6
--- /dev/null
+++ b/tools/testing/selftests/dynamic_debug/config
@@ -0,0 +1,7 @@
+CONFIG_PRINTK=y
+CONFIG_DYNAMIC_DEBUG=y
+CONFIG_PROC_FS=y
+CONFIG_DEBUG_FS=y
+CONFIG_MODULES=y
+CONFIG_MODULE_UNLOAD=y
+CONFIG_TEST_DYNAMIC_DEBUG=m
diff --git a/tools/testing/selftests/dynamic_debug/dyndbg_selftest.sh b/tools/testing/selftests/dynamic_debug/dyndbg_selftest.sh
new file mode 100755
index 000000000000..f4d9bab974e6
--- /dev/null
+++ b/tools/testing/selftests/dynamic_debug/dyndbg_selftest.sh
@@ -0,0 +1,524 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Kselftest for core dynamic_debug query parsing and control-file updates.
+#
+# Checks semantic invariants directly:
+# - Valid queries succeed (write returns 0).
+# - Invalid queries fail (write returns non-zero) and emit the expected
+#   pr_err() substring to dmesg (when /dev/kmsg is writable).
+# - Basic queries on built-in kernel/params.c update only the targeted
+#   slice of control and restore the original flags on exit.
+# - Numeric classmap module tests (test_dynamic_debug) verify class
+#   flags in control and runtime pr_debug() output via do_prints.
+#
+# Exit codes follow kselftest conventions: 0=PASS, 1=FAIL, 4=SKIP.
+
+set -u
+
+KSFT_PASS=0
+KSFT_FAIL=1
+KSFT_SKIP=4
+
+DD_VERBOSE="${DD_VERBOSE:-0}"
+case "$DD_VERBOSE" in
+	''|*[!0-9]*) DD_VERBOSE=0 ;;
+esac
+VERBOSE_PARAM="/sys/module/dynamic_debug/parameters/verbose"
+
+if [ -t 1 ] && [ -t 2 ]; then
+	GREEN='\033[0;32m'
+	RED='\033[0;31m'
+	YELLOW='\033[0;33m'
+	NC='\033[0m'
+else
+	GREEN=''
+	RED=''
+	YELLOW=''
+	NC=''
+fi
+
+PASS_CT=0
+FAIL_CT=0
+SKIP_CT=0
+SEQ_CT=0
+CAN_MARK_KMSG=0
+CONTROL_FILE=""
+LOADED_TEST_MOD=0
+MOD_PARAMS_DIR="/sys/module/test_dynamic_debug/parameters"
+ORIG_BITS=""
+ORIG_LEVEL=""
+ORIG_VERBOSE=""
+SAVED_PARAMS=""
+SAVED_TEST_MOD=""
+TMPDIR_DD=""
+
+restore_saved_flags() {
+	local file="$1"
+	local loc flags
+
+	[ -n "$file" ] && [ -f "$file" ] && \
+	[ -n "$CONTROL_FILE" ] && [ -w "$CONTROL_FILE" ] || return 0
+
+	while read -r loc flags; do
+		[ -n "$loc" ] && [ -n "$flags" ] || continue
+		printf 'file %s =%s\n' "$loc" "$flags" \
+			> "$CONTROL_FILE" 2>/dev/null || true
+	done < "$file"
+}
+
+cleanup() {
+	trap '' HUP INT TERM
+
+	if [ "$LOADED_TEST_MOD" -eq 1 ] && \
+	   [ -e /sys/module/test_dynamic_debug/refcnt ]; then
+		rmmod test_dynamic_debug 2>/dev/null || true
+	else
+		if [ -n "$ORIG_BITS" ] && \
+		   [ -w "$MOD_PARAMS_DIR/p_disjoint_bits" ]; then
+			printf '%s\n' "$ORIG_BITS" \
+				> "$MOD_PARAMS_DIR/p_disjoint_bits" 2>/dev/null || true
+		fi
+		if [ -n "$ORIG_LEVEL" ] && \
+		   [ -w "$MOD_PARAMS_DIR/p_level_num" ]; then
+			printf '%s\n' "$ORIG_LEVEL" \
+				> "$MOD_PARAMS_DIR/p_level_num" 2>/dev/null || true
+		fi
+		restore_saved_flags "$SAVED_TEST_MOD"
+	fi
+	restore_saved_flags "$SAVED_PARAMS"
+	if [ -n "$ORIG_VERBOSE" ] && [ -w "$VERBOSE_PARAM" ]; then
+		printf '%s\n' "$ORIG_VERBOSE" > "$VERBOSE_PARAM" 2>/dev/null || true
+	fi
+	if [ -n "$TMPDIR_DD" ] && [ -d "$TMPDIR_DD" ]; then
+		rm -rf "$TMPDIR_DD"
+	fi
+}
+
+pass() {
+	PASS_CT=$((PASS_CT + 1))
+	if [ "$DD_VERBOSE" -ge 1 ]; then
+		printf "${GREEN}PASS${NC}: %s\n" "$1"
+	fi
+}
+
+fail() {
+	FAIL_CT=$((FAIL_CT + 1))
+	printf "${RED}FAIL${NC}: %s\n" "$1" >&2
+}
+
+skip() {
+	SKIP_CT=$((SKIP_CT + 1))
+	printf "${YELLOW}SKIP${NC}: %s\n" "$1"
+}
+
+check_prereqs() {
+	local tool
+
+	for tool in awk diff dmesg grep mktemp mv rm sort tr; do
+		if ! command -v "$tool" >/dev/null 2>&1; then
+			echo "SKIP: missing required tool '$tool'"
+			exit "$KSFT_SKIP"
+		fi
+	done
+
+	if [ -e /proc/dynamic_debug/control ]; then
+		CONTROL_FILE="/proc/dynamic_debug/control"
+	elif [ -e /sys/kernel/debug/dynamic_debug/control ]; then
+		CONTROL_FILE="/sys/kernel/debug/dynamic_debug/control"
+	else
+		echo "SKIP: dynamic_debug control file not found"
+		exit "$KSFT_SKIP"
+	fi
+
+	if [ ! -r "$CONTROL_FILE" ] || [ ! -w "$CONTROL_FILE" ]; then
+		echo "SKIP: $CONTROL_FILE is not readable/writable (need root?)"
+		exit "$KSFT_SKIP"
+	fi
+
+	if ! dmesg >/dev/null 2>&1; then
+		echo "SKIP: dmesg is not readable (dmesg_restrict?)"
+		exit "$KSFT_SKIP"
+	fi
+
+	trap cleanup EXIT
+	trap 'exit 129' HUP
+	trap 'exit 130' INT
+	trap 'exit 143' TERM
+	TMPDIR_DD=$(mktemp -d) || {
+		echo "FAIL: mktemp -d failed" >&2
+		exit "$KSFT_FAIL"
+	}
+
+	# devkmsg_open() returns -EPERM when printk.devkmsg=off (and
+	# /proc/sys/kernel/printk_devkmsg may be absent), so probe directly.
+	if [ -w /dev/kmsg ] && \
+	   printf '<6>DYNDBG_TEST_PROBE_%s\n' "$$" > /dev/kmsg 2>/dev/null; then
+		CAN_MARK_KMSG=1
+	fi
+
+	if [ -r "$VERBOSE_PARAM" ] && [ -w "$VERBOSE_PARAM" ]; then
+		ORIG_VERBOSE=$(<"$VERBOSE_PARAM")
+	fi
+}
+
+write_query() {
+	printf '%s\n' "$1" > "$CONTROL_FILE" 2>/dev/null
+}
+
+# Verify a valid query writes cleanly (exit 0).
+dd_ok() {
+	local query="$1"
+	local label="${2:-$query}"
+
+	if write_query "$query"; then
+		pass "ok: $label"
+	else
+		fail "ok: expected success for '$query'"
+	fi
+}
+
+# Emit dmesg lines strictly between start and end markers.
+# Returns non-zero if either marker is missing (e.g. ring buffer wrapped).
+dmesg_slice() {
+	local start_mark="$1"
+	local end_mark="$2"
+	local filt="${3:-}"
+
+	dmesg | awk -v s="$start_mark" -v e="$end_mark" -v f="$filt" '
+		index($0, s) { on = 1; seen_s = 1; next }
+		index($0, e) { on = 0; seen_e = 1; next }
+		on && (f == "" || index($0, f)) { print }
+		END { exit !(seen_s && seen_e) }
+	'
+}
+
+# Verify an invalid query fails and emits the expected pr_err() substring.
+dd_err() {
+	local query="$1"
+	local expect="$2"
+	local start_mark end_mark slice rc mark_ok=0
+
+	SEQ_CT=$((SEQ_CT + 1))
+	start_mark="DYNDBG_TEST_START_${$}_${SEQ_CT}"
+	end_mark="DYNDBG_TEST_END_${$}_${SEQ_CT}"
+
+	if [ "$CAN_MARK_KMSG" -eq 1 ] && \
+	   printf '<6>%s\n' "$start_mark" > /dev/kmsg 2>/dev/null; then
+		mark_ok=1
+	fi
+
+	write_query "$query"
+	rc=$?
+
+	if [ "$rc" -eq 0 ]; then
+		if [ "$mark_ok" -eq 1 ]; then
+			printf '<6>%s\n' "$end_mark" > /dev/kmsg 2>/dev/null || true
+		fi
+		fail "err: expected failure for '$query' (got exit 0)"
+		return
+	fi
+
+	if [ "$mark_ok" -ne 1 ] || \
+	   ! printf '<6>%s\n' "$end_mark" > /dev/kmsg 2>/dev/null; then
+		skip "err(no-kmsg): $expect"
+		return
+	fi
+	if ! slice=$(dmesg_slice "$start_mark" "$end_mark" "dyndbg:"); then
+		skip "err(lost-kmsg-marker): $expect"
+		return
+	fi
+
+	if printf '%s\n' "$slice" | grep -Fq -- "$expect"; then
+		pass "err: '$expect'"
+	else
+		fail "err: '$query' missing '$expect' in dmesg (got: $slice)"
+	fi
+}
+
+ft_grammar_ok() {
+	dd_ok "module foo +_" "module keyword"
+	dd_ok "func bar +_" "func keyword"
+	dd_ok "file baz.c +_" "file keyword"
+	dd_ok "format \"hello world\" +_" "quoted format"
+	dd_ok "line 10-20 +_" "line range"
+	dd_ok "file foo.c:10 +_" "file:line spec"
+	dd_ok "file foo.c:10-20 +_" "file:line-range spec"
+	dd_ok "file foo.c:bar +_" "file:func spec"
+	dd_ok "module foo file bar.c func baz +_" "combined specifiers"
+}
+
+ft_grammar_errs() {
+	# Keep verbose quiet during expected errors; pr_err() still fires.
+	if [ -n "$ORIG_VERBOSE" ] && [ -w "$VERBOSE_PARAM" ]; then
+		printf '0\n' > "$VERBOSE_PARAM" 2>/dev/null || true
+	fi
+
+	dd_err 'module foo format "unclosed +p' "unclosed quote"
+	dd_err "module foo unknown_kw val +p" "unknown keyword"
+	dd_err "module foo %pm" "bad flag-op %"
+	dd_err "module foo +pfmH" "unknown flag 'H'"
+	dd_err "module foo +x" "unknown flag 'x'"
+	dd_err "w1 w2 w3 w4 w5 w6 w7 w8 w9 w10" "too many words"
+	dd_err "func w2 w3 w4 +p" "unknown keyword"
+	dd_err "module foo line =_" "expecting pairs"
+	dd_err "func foo func bar =_" "overridden by bar"
+	dd_err "file foo.c file bar.c =_" "overridden by bar.c"
+	dd_err "module foo module baz =_" "overridden by baz"
+	dd_err "format foo format bar =_" "overridden by bar"
+	dd_err "line 10 line 20 +l" "line used 2x"
+	dd_err "line 10a +pl" "bad line-number: 10a"
+	dd_err "line 100-10 +pf" "last-line:10 < 1st-line:100"
+	dd_err "func foo file bar.c:f_bar =_" "overridden by f_bar"
+	dd_err "file bar.c:100-10 +pf" "last-line:10 < 1st-line:100"
+	dd_err "file bar.c:10a +pl" "bad line-number: 10a"
+	dd_err "line 10-20 file bar.c:30 +pl" "line used 2x"
+
+	if [ -n "$ORIG_VERBOSE" ] && [ -w "$VERBOSE_PARAM" ]; then
+		printf '%s\n' "$ORIG_VERBOSE" > "$VERBOSE_PARAM" 2>/dev/null || true
+	fi
+}
+
+check_flags() {
+	local label="$1"
+	local expect="$2"
+	local actual
+
+	actual=$(awk -F' ' '$1 ~ /^kernel\/params\.c:/ {
+		print $3
+	}' "$CONTROL_FILE" | sort -u | tr '\n' ' ')
+	if [ "$actual" = "$expect " ]; then
+		pass "flags: $label ($expect)"
+	else
+		fail "flags: $label expected '$expect', got '${actual% }'"
+	fi
+}
+
+check_outside_unchanged() {
+	local before="$1"
+	local after="$2"
+	local label="$3"
+	local diff_out
+
+	if diff_out=$(diff -u "$before" "$after"); then
+		pass "isolated: $label"
+	else
+		fail "isolated: $label modified sites outside kernel/params.c"
+		printf '%s\n' "$diff_out" >&2
+	fi
+}
+
+ft_builtin_queries() {
+	local out_before out_after
+
+	if ! grep -q '^kernel/params\.c:' "$CONTROL_FILE"; then
+		skip "ft_builtin_queries (no built-in kernel/params.c sites)"
+		return
+	fi
+
+	local saved_tmp="$TMPDIR_DD/saved_params.tmp"
+	if ! awk '{
+		if ($1 ~ /^kernel\/params\.c:/) {
+			sub(/^=/, "", $3)
+			print $1, $3
+		}
+	}' "$CONTROL_FILE" > "$saved_tmp" || \
+	   ! mv "$saved_tmp" "$TMPDIR_DD/saved_params" || \
+	   [ ! -s "$TMPDIR_DD/saved_params" ]; then
+		fail "ft_builtin_queries: failed to back up kernel/params.c flags"
+		return
+	fi
+	SAVED_PARAMS="$TMPDIR_DD/saved_params"
+
+	out_before="$TMPDIR_DD/outside_before"
+	out_after="$TMPDIR_DD/outside_after"
+	if ! awk '$1 !~ /^kernel\/params\.c:/' "$CONTROL_FILE" > "$out_before"; then
+		fail "ft_builtin_queries: failed to snapshot control before test"
+		return
+	fi
+
+	dd_ok "file kernel/params.c =_" "clear kernel/params.c"
+	check_flags "cleared" "=_"
+
+	dd_ok "file kernel/params.c =p" "set =p"
+	check_flags "=p" "=p"
+
+	dd_ok "file kernel/params.c +lfmt" "add +lfmt"
+	check_flags "+lfmt" "=pmflt"
+
+	dd_ok "file kernel/params.c -lfmt" "remove -lfmt"
+	check_flags "-lfmt" "=p"
+
+	dd_ok "file kernel/params.c =_" "reset =_"
+	check_flags "reset" "=_"
+
+	if ! awk '$1 !~ /^kernel\/params\.c:/' "$CONTROL_FILE" > "$out_after"; then
+		fail "ft_builtin_queries: failed to snapshot control after test"
+		return
+	fi
+	check_outside_unchanged "$out_before" "$out_after" "kernel/params.c"
+}
+
+check_class_flags() {
+	local cls="$1"
+	local expect="$2"
+	local actual
+
+	actual=$(awk -v c="class:$cls" '
+		$2 ~ /^\[test_dynamic_debug\]/ && $NF == c { print $3 }
+	' "$CONTROL_FILE" | sort -u | tr '\n' ' ')
+	if [ "$actual" = "$expect " ]; then
+		pass "class $cls flags ($expect)"
+	else
+		fail "class $cls expected '$expect', got '${actual% }'"
+	fi
+}
+
+check_do_prints() {
+	local params_dir="$1"
+	local label="$2"
+	local expect_on="$3"
+	local expect_off="$4"
+	local start_mark end_mark slice msg
+
+	if [ "$CAN_MARK_KMSG" -ne 1 ] || [ ! -w "$params_dir/do_prints" ]; then
+		skip "do_prints: $label (/dev/kmsg or do_prints unavailable)"
+		return
+	fi
+
+	SEQ_CT=$((SEQ_CT + 1))
+	start_mark="DYNDBG_TEST_START_${$}_${SEQ_CT}"
+	end_mark="DYNDBG_TEST_END_${$}_${SEQ_CT}"
+
+	if ! printf '<6>%s\n' "$start_mark" > /dev/kmsg 2>/dev/null; then
+		skip "do_prints: $label (/dev/kmsg write failed)"
+		return
+	fi
+
+	if ! printf '1\n' > "$params_dir/do_prints" 2>/dev/null; then
+		fail "do_prints ($label): write failed"
+		return
+	fi
+
+	if ! printf '<6>%s\n' "$end_mark" > /dev/kmsg 2>/dev/null; then
+		skip "do_prints: $label (/dev/kmsg end marker failed)"
+		return
+	fi
+
+	if ! slice=$(dmesg_slice "$start_mark" "$end_mark"); then
+		skip "do_prints: $label (lost kmsg markers)"
+		return
+	fi
+
+	for msg in $expect_on; do
+		if printf '%s\n' "$slice" | grep -F -- "test_dd:" | \
+		   grep -Fq -- "$msg msg"; then
+			pass "pr_debug on ($label): $msg"
+		else
+			fail "pr_debug on ($label): missing '$msg msg'"
+		fi
+	done
+
+	for msg in $expect_off; do
+		if printf '%s\n' "$slice" | grep -F -- "test_dd:" | \
+		   grep -Fq -- "$msg msg"; then
+			fail "pr_debug off ($label): unexpected '$msg msg'"
+		else
+			pass "pr_debug off ($label): $msg"
+		fi
+	done
+}
+
+ft_test_module() {
+	if [ ! -d "$MOD_PARAMS_DIR" ]; then
+		if [ ! -e /proc/modules ] || \
+		   ! command -v modprobe >/dev/null 2>&1 || \
+		   ! command -v rmmod >/dev/null 2>&1; then
+			skip "ft_test_module (no module support)"
+			return
+		fi
+		trap '' HUP INT TERM
+		if ! modprobe -q test_dynamic_debug 2>/dev/null; then
+			trap 'exit 129' HUP
+			trap 'exit 130' INT
+			trap 'exit 143' TERM
+			skip "ft_test_module (test_dynamic_debug unavailable)"
+			return
+		fi
+		if [ -e /sys/module/test_dynamic_debug/refcnt ]; then
+			LOADED_TEST_MOD=1
+		fi
+		trap 'exit 129' HUP
+		trap 'exit 130' INT
+		trap 'exit 143' TERM
+	fi
+
+	if [ ! -w "$MOD_PARAMS_DIR/p_disjoint_bits" ] || \
+	   [ ! -w "$MOD_PARAMS_DIR/p_level_num" ]; then
+		skip "ft_test_module (numeric classmap params missing)"
+		return
+	fi
+
+	if [ "$LOADED_TEST_MOD" -eq 0 ]; then
+		local saved_tmp="$TMPDIR_DD/saved_test_mod.tmp"
+		[ -r "$MOD_PARAMS_DIR/p_disjoint_bits" ] && \
+			ORIG_BITS=$(<"$MOD_PARAMS_DIR/p_disjoint_bits")
+		[ -r "$MOD_PARAMS_DIR/p_level_num" ] && \
+			ORIG_LEVEL=$(<"$MOD_PARAMS_DIR/p_level_num")
+		if awk '$2 ~ /^\[test_dynamic_debug\]/ &&
+			$NF ~ /^class:(D2_CORE|D2_DRIVER|D2_KMS|V1|V2|V3)$/ {
+			sub(/^=/, "", $3)
+			print $1, $3
+		}' "$CONTROL_FILE" > "$saved_tmp" && \
+		   mv "$saved_tmp" "$TMPDIR_DD/saved_test_mod"; then
+			SAVED_TEST_MOD="$TMPDIR_DD/saved_test_mod"
+		fi
+	fi
+
+	if ! printf '0x3\n' > "$MOD_PARAMS_DIR/p_disjoint_bits" 2>/dev/null; then
+		fail "write p_disjoint_bits=0x3 failed"
+		return
+	fi
+	check_class_flags "D2_CORE" "=p"
+	check_class_flags "D2_DRIVER" "=p"
+	check_class_flags "D2_KMS" "=_"
+	check_do_prints "$MOD_PARAMS_DIR" "bits=0x3" "D2_CORE D2_DRIVER" "D2_KMS"
+
+	if ! printf '0\n' > "$MOD_PARAMS_DIR/p_disjoint_bits" 2>/dev/null; then
+		fail "write p_disjoint_bits=0 failed"
+		return
+	fi
+	check_class_flags "D2_CORE" "=_"
+	check_class_flags "D2_DRIVER" "=_"
+
+	if ! printf '3\n' > "$MOD_PARAMS_DIR/p_level_num" 2>/dev/null; then
+		fail "write p_level_num=3 failed"
+		return
+	fi
+	check_class_flags "V1" "=p"
+	check_class_flags "V2" "=p"
+	check_class_flags "V3" "=_"
+	check_do_prints "$MOD_PARAMS_DIR" "level=3" "V1 V2" "V3"
+
+	if ! printf '0\n' > "$MOD_PARAMS_DIR/p_level_num" 2>/dev/null; then
+		fail "write p_level_num=0 failed"
+		return
+	fi
+	check_class_flags "V1" "=_"
+	check_class_flags "V2" "=_"
+}
+
+check_prereqs
+ft_grammar_ok
+ft_grammar_errs
+ft_builtin_queries
+ft_test_module
+
+echo "dynamic_debug selftest: pass=$PASS_CT fail=$FAIL_CT skip=$SKIP_CT"
+if [ "$FAIL_CT" -ne 0 ]; then
+	exit "$KSFT_FAIL"
+fi
+if [ "$PASS_CT" -eq 0 ] && [ "$SKIP_CT" -ne 0 ]; then
+	exit "$KSFT_SKIP"
+fi
+exit "$KSFT_PASS"

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-dd-selftest-v1-98f88905e019

Best regards,
-- 
Jim Cromie <jim.cromie@gmail.com>


