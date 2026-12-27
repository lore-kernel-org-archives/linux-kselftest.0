Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390906;
	b=DJ2Iabjli/N6wcB9iyAp93doD6yrYNuy3DbjilH+MRnIPbuY4IeSnL79zNvYfiipKjyX
	 6owzJ/Qv9M59gnXpsg06hzpNgb5gzVRZvYIvGhfSNlnxdwOir/yEZb2D5PIw8UtwFWdsP
	 dNdTEZZG4ZuJt/717pjH1zl8wz+IDXPZYOnXsn78VRGVcICNgCCfpWCbyURHn00txTKPy
	 I94/s6064jxQrYsvgNY5N4Gyko6T6cfOO1HFkFnBAtvVoJp34G2P52ikOjDSaz4DnoVtv
	 VWkACAFMNC70GSwdDLlZXcOKrhD1kG8u4fEJEDqUkjB4uCHgAGRH50AHpYcIWrJQrUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b079fB8YvkZu1ZZh5sio3qBGlFfWqj/+4MOGiC4D3cU=;
	b=na4Lqmj46i2Wey3Tfchzy82rV5Z5YRvpEicRylzdn3IY/PtMSrbGF6pVigIk8w8XuW3J
	 NL2OONO2tNG1p8lG8nPPI1PBlKuYzAr1PLxws/ZFFWowgeQe1zbSJLq4Upo9xKC5mmymL
	 Fc+RyDIcSgLIpo+x/4IDLHOFwAg+SQcBIl1EIFThQIaiHpmFZgH8NWJ/5KQR5XiFogkLP
	 BCaBg/mRUETpqwiOKg7Ff9EHI00+dkGozvXVC+Ymv/QebE1XuYUwwXpEa8YpIzG68bMhs
	 HT504ZbQ6dK3sP313JmG584+XejR49kVqEqrWyWagsYOwTQIrjHbyYCuEVFqWQBJe/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=afm5LR1H;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCC2606A320
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 17:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FCC2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=afm5LR1H
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so2472503a12.1
        for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 09:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390905; x=1798995705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b079fB8YvkZu1ZZh5sio3qBGlFfWqj/+4MOGiC4D3cU=;
        b=afm5LR1HNIEOfol+IeyPtAphLqpgo/Y/+oEObSSiWUYPvuIAHbW73/2m7LJXQBBUkW
         d166u8LsB85sQVAKZCfm7OQo2zby29yj5Fo2TaLvnNg1rx3BBBe8nSQNQ4ora/SbCFzm
         Ki0WBs2AOW7bWO0k+4mhDsxW/MTJ6RxQFubBwKY4Dtlpx/XUFRzC+jEYmvu5ng4PXsWN
         MRFGza1A6rgzZeg0RY8IkCUyVaj9fxJfZ13NLDGF12w4bX3gZIBTx17zKo5WIQfb7ENY
         /i9UBBO7fzlOcbe7K5laXZ2LTNvEa4zMemr33umk19b6DzxtlJd5EIxbFnvpRrZPlZcD
         kZyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390905; x=1798995705;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b079fB8YvkZu1ZZh5sio3qBGlFfWqj/+4MOGiC4D3cU=;
        b=kXfAS1OytgE7v3XprRBRDPh4oCQ6HNfWJMOD8OO9RsoT6ZnHLBpuXWN08z0ZEsHV3m
         AFjsVVo8MhDIKyafn1H3Mjnz9AoCKZviLpoeQ1TKimv7AfTXZ9jLijD9Pt+1dvbxz5IG
         aLSCH7aM8f5k5hqzcicGEQzgZvyUmHwnmE+/ykh+Jww7RoJCL30Ph99Ur3MvWMQrYzUY
         D/24muWVZymkS3VL7T3RTWOEpxgH3lhL7rVBbgTSIEG7c/iTgJNeuf69ttIRmIsVqQh/
         Y2jlybXlVTCf/HTZMtE4gXUsLbiHoBMeKDNg4i2PdVLE4IY0GQLt7xx6Bwde+MCjj7Ts
         S7ug==
X-Forwarded-Encrypted: i=1; AL+hErGIFk6y/aM1GYjkhc4/711Spl5rlPtia9KZkYUF4hsN+ig6ZXF9SP1dofKDoc8fUkY5GDu8UM/6ps2jV0h8oPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnZpd2XMDD0vn5XrjlA22z4XmsKTYDgRhLydtDf4bIbFopPn7g
	GBH1EuJ7g6LPcaMgIDQKJJbgc20D8ZAmBC9l4kQxidKFSqtCHq/kf5rc
X-Gm-Gg: AZFdTZcA60nR5d/17vGVzghy7q7wIwJc8NQDW/kLLgvVj18qUtG7IGmTAcRV6HwmHYf
	Dv98Smi5+gkEjB4q9PefVBH7w4SlHFFSyEyn7ysLkPVsdTiaLS+hd78MKtVdxDs3sI56gcEltsk
	XFg03R4TpInWcvTbmuyCwbCYiLA8j1KYCiEavLD4NQM5Ujro9u4l1/20J6CE+LTLwWWe0QywAoU
	xD4vs7LnAAlzaGlbGBzUbrhBxHjT6TOommJ+joV5ZYPPd4esAjyvOhGMgdem2ejNji3h8Y/w1uk
	Is1UKudhIJkMCvJMJ8Avk0dN28D118PLGfRV/kjKwr/uCM25S3GJimbEpKESBfz8t6Bs/nT2kpt
	gNjQjxqe3Ed9UI+FfePlBg/aaT4+TP9tnLf97nJuEIQ35cWKxNMs68GWP/2I/HNJS+iff26HA3c
	J9yK3djsuEnLBsQUAwT0XJS0vj3Z0DL2qnP+cwwUEJmtS6Dbx4ADI0W8iWIfxPOVf2TdCcDFGyZ
	jv3GqcHPQHTNAEVDuzdoC5of2N5AyA/LMam6EGmHSsHt0XVuOYlPR12jTvLuxsQNX3vnmJPF62S
	+K7EP7Dc6uB3wJJGmTZaY7QrLfqwfirDnH3cr/XtupiXvHB5ddC/gV52sme7aa/Li6NKsk17wBH
	uWgBek0TfmRxrAfi6nXr5aIzWyv2vkc481PvzcuiduizEwAodswDYh17fIfqxvFCrqw==
X-Received: by 2002:a17:90a:d443:b0:3bc:78ba:c891 with SMTP id 98e67ed59e1d1-3bc78ca215fmr1694041a91.21.1798390904637;
        Sun, 27 Dec 2026 09:01:44 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:44 -0800 (PST)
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
Subject: [PATCH 05/14] rcutorture: Keep kvm-again from overwriting earlier results
Date: Mon, 28 Dec 2026 01:00:58 +0800
Message-ID: <d650f2d91b868a9c13ba52ea66ffa2b802176616.1798390398.git.kunwu.chan@gmail.com>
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

Two reruns started in the same second can pick the same directory.
The second copy then lands inside the first run, but cleanup still
removes the first run's console logs and exit statuses.

Create the destination exclusively unless the user asked for an
in-place rerun.  Resolve the source path before copying and reject
linked subdirectories.  Otherwise even a dry run can change another
run's qemu-cmd.  Reject a destination inside the source before
creating it, so a failed copy cannot change the original results.

Unlink copied outputs before writing them.  Rename each new command
into place only after the rewrite succeeds.  For an in-place dry
run with a console log, print the command and keep the original.

For remote runs, take the scripts from the current tree.  A nested
result directory need not have a bin directory two levels up.

Fixes: 7cf86c0b6279 ("torture: Add kvm-again.sh to rerun a previous torture-test")
Fixes: f121fbbdafeb ("rcutorture: Permit kvm-again.sh to re-use the build directory")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../selftests/rcutorture/bin/functions.sh     |   6 +
 .../selftests/rcutorture/bin/kvm-again.sh     | 119 ++++++++++++------
 .../selftests/rcutorture/bin/kvm-remote.sh    |   3 +-
 3 files changed, 86 insertions(+), 42 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/functions.sh b/tools/testing/selftests/rcutorture/bin/functions.sh
index 590b99c57a2f..0f75df10f696 100755
--- a/tools/testing/selftests/rcutorture/bin/functions.sh
+++ b/tools/testing/selftests/rcutorture/bin/functions.sh
@@ -361,6 +361,12 @@ extract_ftrace_from_console() {
 	capture == 2'
 }
 
+# Create parents as needed, but never reuse an existing run.
+kvm_create_run_dir ()
+{
+	mkdir -p "$(dirname "$1")" && mkdir "$1"
+}
+
 # List directories with build or guest records.  A rerun must account for
 # every scenario that kvm-recheck.sh can find, even without a qemu-cmd.
 kvm_result_dirs ()
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-again.sh b/tools/testing/selftests/rcutorture/bin/kvm-again.sh
index f71df5e9f6a0..16918714e98c 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-again.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-again.sh
@@ -12,8 +12,9 @@
 scriptname=$0
 args="$*"
 
-T="`mktemp -d ${TMPDIR-/tmp}/kvm-again.sh.XXXXXX`"
-trap 'rm -rf $T' 0
+T=$(mktemp -d "${TMPDIR-/tmp}/kvm-again.sh.XXXXXX") || exit 1
+qemu_cmd_tmp=
+trap 'rm -rf "$T"; test -z "$qemu_cmd_tmp" || rm -f "$qemu_cmd_tmp"' 0
 
 if ! test -d tools/testing/selftests/rcutorture/bin
 then
@@ -28,6 +29,9 @@ then
 	echo "Usage: $scriptname /path/to/old/run [ options ]"
 	exit 1
 fi
+# Keep paths valid after changing directories. Copy a directory, even
+# when the caller supplied a symlink such as res/latest.
+oldrun=$(CDPATH= cd -P -- "$oldrun" && pwd -P) || exit 1
 if test -f "$oldrun/torture_suite"
 then
 	torture_suite="`cat $oldrun/torture_suite`"
@@ -86,11 +90,6 @@ do
 		got_datestamp=y
 		ds=$2
 		rundir="$resdir/$ds"
-		if test -e "$rundir"
-		then
-			echo "--datestamp $2: Already exists."
-			usage
-		fi
 		shift
 		;;
 	--dryrun)
@@ -125,13 +124,11 @@ do
 		soft)
 			arg_link="cp -Rs"
 			;;
-		inplace)
-			arg_link="inplace"
-			rundir="$oldrun"
+		inplace|inplace-force)
+			arg_link="$2"
 			;;
-		inplace-force)
-			arg_link="inplace-force"
-			rundir="$oldrun"
+		*)
+			usage
 			;;
 		esac
 		shift
@@ -149,11 +146,6 @@ do
 		fi
 		got_rundir=y
 		rundir=$2
-		if test -e "$rundir"
-		then
-			echo "--rundir $2: Already exists."
-			usage
-		fi
 		shift
 		;;
 	*)
@@ -171,12 +163,35 @@ then
 	arg_link="$default_link"
 fi
 
+case "$arg_link" in
+inplace|inplace-force)
+	if test -n "$got_rundir$got_datestamp"
+	then
+		echo "An in-place rerun cannot specify a new results directory." >&2
+		usage
+	fi
+	inplace=1
+	rundir="$oldrun"
+	;;
+*)	inplace= ;;
+esac
+
 echo ---- Re-run results directory: $rundir
 
+# Both cleanup and command rewriting follow directory symlinks.
+for dir in "$oldrun"/*
+do
+	if test -L "$dir" && test -d "$dir"
+	then
+		echo "$scriptname: Cannot rerun linked directory: $dir" >&2
+		exit 2
+	fi
+done
+
 qemu_binary="$(find "$oldrun" -maxdepth 2 -name 'qemu-cmd' -type f 2>/dev/null | head -1 | xargs -r grep -v '^#' 2>/dev/null | awk 'NF { print $1; exit }')"
 boot_image="`identify_boot_image "$qemu_binary"`"
 
-if test "$oldrun" = "$rundir"
+if test -n "$inplace"
 then
 	# Check for a run having already happened.
 	find "$rundir" -name console.log -print > $T/oldrun-console.log
@@ -258,24 +273,35 @@ do
 	fi
 done < "$T/planned"
 
-if test "$oldrun" != "$rundir"
+if test -z "$inplace"
 then
-	# Copy old run directory tree over and adjust.
-	mkdir -p "`dirname "$rundir"`"
-	if ! $arg_link "$oldrun" "$rundir"
+	# A failed recursive copy would leave a pending run in the source.
+	dest=$(realpath -m -- "$rundir") || exit 1
+	case "$dest" in
+	"$oldrun"/*)
+		echo "$scriptname: Cannot copy a run into itself: $rundir" >&2
+		exit 1
+		;;
+	esac
+	kvm_create_run_dir "$rundir" || exit 1
+	if ! $arg_link "$oldrun/." "$rundir"
 	then
 		echo "Cannot copy from $oldrun to $rundir."
 		usage
 	fi
-	rm -f "$rundir/scenarios" || exit 1
+	rm -f "$rundir/scenarios" "$rundir/re-run" || exit 1
 	cp "$T/scenarios" "$rundir/scenarios" || exit 1
-	rm -f "$rundir"/*/{console.log,console.log.diags,qemu_pid,qemu-pid,qemu-retval,Warnings,kvm-test-1-run.sh.out,kvm-test-1-run-qemu.sh.out} "$rundir"/log
+	rm -f "$rundir"/*/{console.log,console.log.diags,console.log.ftrace,Warnings} \
+		"$rundir"/*/{qemu_pid,qemu-pid,qemu-retval,qemu-affinity,Make.out.diags} \
+		"$rundir"/*/{kvm-test-1-run.sh.out,kvm-test-1-run-qemu.sh.out} \
+		"$rundir"/{log,remote-log,kcsan.sum,STOP.1} || exit 1
 	touch "$rundir/log"
 	echo $scriptname $args | tee -a "$rundir/log"
-	echo $oldrun > "$rundir/re-run"
-	if ! test -d "$rundir/../../bin"
+	printf '%s\n' "$oldrun" > "$rundir/re-run" || exit 1
+	# An old run can be several levels below res/.
+	if test -n "$arg_remote" && ! test -d "$rundir/../../bin"
 	then
-		$arg_link "$oldrun/../../bin" "$rundir/../.."
+		$arg_link "$RCUTORTURE/bin" "$rundir/../.." || exit 1
 	fi
 	if test "`basename "$boot_image"`" != vmlinux
 	then
@@ -283,23 +309,34 @@ then
 	fi
 fi
 
-# Find runs to be done based on their qemu-cmd files.
-for i in $rundir/*/qemu-cmd
+# A copied qemu-cmd may still link to the source run.
+while read -r scenario
 do
-	cp "$i" $T
-	qemu_cmd_dir="`dirname "$i"`"
-	kernel_dir="`echo $qemu_cmd_dir | sed -e 's/\.[0-9]\+$//'`"
-	jitter_dir="`dirname "$kernel_dir"`"
-	kvm-transform.sh "$kernel_dir/`basename $boot_image`" "$qemu_cmd_dir/console.log" "$jitter_dir" "$dur" "$bootargs" < $T/qemu-cmd > $i
+	qemu_cmd_dir="$rundir/$scenario"
+	i="$qemu_cmd_dir/qemu-cmd"
+	kernel_dir=$(printf '%s\n' "$qemu_cmd_dir" | sed -e 's/\.[0-9]\+$//')
+	jitter_dir=$(dirname "$kernel_dir")
+	qemu_cmd_tmp=$(mktemp "$qemu_cmd_dir/.qemu-cmd.XXXXXX") || exit 1
+	kvm-transform.sh "$kernel_dir/$(basename "$boot_image")" \
+		"$qemu_cmd_dir/console.log" "$jitter_dir" "$dur" "$bootargs" \
+		< "$i" > "$qemu_cmd_tmp" || exit $?
 	if test -n "$arg_remote"
 	then
-		echo "# TORTURE_KCONFIG_GDB_ARG=''" >> $i
+		echo "# TORTURE_KCONFIG_GDB_ARG=''" >> "$qemu_cmd_tmp" || exit 1
 	fi
-done
-
-# Extract settings from the last qemu-cmd file transformed above.
-grep '^#' $i | sed -e 's/^# //' > $T/qemu-cmd-settings
-. $T/qemu-cmd-settings
+	# Recheck uses qemu-cmd to identify the test that produced the log.
+	# An in-place dry run must not relabel an earlier measurement.
+	if test -n "$dryrun" && test -n "$inplace" && test -f "$qemu_cmd_dir/console.log"
+	then
+		cat "$qemu_cmd_tmp" || exit 1
+		rm -f "$qemu_cmd_tmp" || exit 1
+		qemu_cmd_tmp=
+		continue
+	fi
+	chmod --reference="$i" "$qemu_cmd_tmp" || exit 1
+	mv -f "$qemu_cmd_tmp" "$i" || exit 1
+	qemu_cmd_tmp=
+done < "$T/planned"
 
 awk '
 {
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-remote.sh b/tools/testing/selftests/rcutorture/bin/kvm-remote.sh
index a8397f86e49d..1dd8ca787f4c 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-remote.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-remote.sh
@@ -117,8 +117,9 @@ else
 		cat $T/kvm-again.sh.out | tee -a "$oldrun/remote-log"
 		exit 2
 	fi
-	cp -a "$rundir" "$RCUTORTURE/res/"
 	oldrun="$RCUTORTURE/res/$ds"
+	kvm_create_run_dir "$oldrun" || exit 1
+	cp -a "$rundir/." "$oldrun" || exit 1
 fi
 echo | tee -a "$oldrun/remote-log"
 echo " ----" kvm-again.sh output: "(`date`)" | tee -a "$oldrun/remote-log"
-- 
2.43.0

