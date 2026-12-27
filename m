Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391739;
	b=dyk6bE+Vcjy1R7Rnxfx3OoyUHLnsGCvDHh6vKDuoNd/oMz4M+pmjGi3iKL+8xFAHMBxd
	 N9RAkAvVVmcsBne1ELqCcr5b1XHdUw79uSPN36znLkE0nqq6Hk5G9rzsGlK3IicVK+SHc
	 0OwJIOIb5Kk0JXdlr48DifaYedxLoHr6wGsB9w7CGsk1sR1yfvGCASgsVCV/W471dDeYq
	 eY9lx25jR7ygkl2zUE0McXD+SQ1r38XlV8UykIZmVJA0zjuY8KAU/zuYnaGSI7qATS/So
	 neHiTFiaYTR8SMamhCh6VpYjVNLuq6KZPX/xWOlR1HO8yxtn9pdTQqGyL0uwuGLQpjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pAjjsmt1bZ2ap7Y2kSx6aLaO5Gx3/XTiWW+U1zKQgDs=;
	b=ZbOwItKSJg2/KQ2DwLysYesFmMg1rPSKsw1GQRVEq/zqOVAHn0Me2GFXkJTEqYAJyFqw
	 qlpYWzeQvu2Vkf1Cei/mSbQARBMhKq1y83hp3GcOcx0KuzSyvXB31/uAJqklg0/z263Ln
	 MuMPFhlwrX9re/pQIwJxr4ebV1Ly5qrZVgMVC3BO771Rs6/RLy5Z8cUiT+nVvSl6ITPBW
	 FCVBv1L9IJ6fYa4J+ia3JUyXExzcvqILw8Vn2IM9ndb5qohmyOEYtp9N3oM+zQY3MXEzT
	 1JC9BcAIHZiwTtB0vBOBts5dLuUO/Q/UWeKZwVG9uJrjTSV4er2YXhOLcEb9U2FusHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bupBw50l;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C10606A33C
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 17:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C10606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bupBw50l
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a456f1491so597931eec.1
        for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 09:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798391738; x=1798996538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pAjjsmt1bZ2ap7Y2kSx6aLaO5Gx3/XTiWW+U1zKQgDs=;
        b=bupBw50lRiaZV4lXu5HuFIJZNjavLFVvA9tD+PbNYmLECXQQu96kz0KpmE0/Uf22Hi
         h7z5UocqFR4IB+RKkI7ijfAylBCADOy2mw5oNcczUwJfx5zbI1daJatsmkTFQfs7OOzu
         ZEn+z7vFp4i7mzv7TVFr5L2o2xrRFVOba+ofJ53qp7dALGTTfFfr9yN9ikeEs9jteMd8
         3fHaHjlLNAKkHU165AQOoZyPBL5hO3NaABwV/KElLw8OlrA0koNheDFgE6X+z15rNZg0
         rr524xnadwte+vJ16L6AL61GAPGsoWHxcaflWmuVS5c/gpEYjaj5rTObf3bpkGIRfoNT
         YnHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798391738; x=1798996538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pAjjsmt1bZ2ap7Y2kSx6aLaO5Gx3/XTiWW+U1zKQgDs=;
        b=DFhR8+NOF0G0GmMaaoDHNNHuwYkccIuo+tBWq6/nbKAg31l+3i+oobLIbJthO12tkA
         iaO8w4/2KsK9nFs9WIcagm5G7JfWTh2TSB76v1Jve3o5boX1XxBXEgE+q6p6lonHKSPR
         mVSSiNrTOeALIPQtSvFPMg6KOLkxc/PZswxvnRFDg+cXtDuPA7u29dGw+QvSQsn+t9ty
         DVo2SVfDysaTcsYsM+dEiHmN9NJzTfjOxyzbaECz4yzKSF4YFmh0ZDoD/+7jWWrTHliW
         q8aBv/pMOXrB4CO7od65tqVVmbYyhIViRo1kL9WhFWD+d36D+2zMt8bliSWi0eLZHge1
         DIww==
X-Forwarded-Encrypted: i=1; AL+hErEtveiIKGH3IDtIbN1Txl/JIaN0uIJwC+ZDOa3RUhl091t2Ca3HT5wKaQSUhsS+kwJJCnojSR/NnP6ND5vqT7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO8kL50MzbTRoaNxAYIXqn2um8rCP7DwA+WTuDMmM/KdtRc0Ap
	SCtMq8yH74RHN7neanKaNpt/ocAVfSgbRe5D7Nwb7ePzOJmc6vDTa3RL
X-Gm-Gg: AZFdTZfbIsy+gVo81cvn6+7tAma3W0orKrHy0ZvbWJRCh0BXkzcqmh6tZ7cDPStWdLd
	T6tbjLeaLdpPbT5PaPuabdIKSOvdCJHWDZ4nroGVVm68WJNzHJWHZzD5Y06/588iObZmTKdqDIo
	LN2SjiuxLI3baYgUkGYBJO51GU9TFbd1V+W77spIgYt1B8il9/JscYI9TTapP5zJ2JNYUcncSIY
	U1OnNgGRvbPIngfBxNX9NHD1ZuA9fmwEDVAFgZ6exMN0t401oFIIEQERmwr5OprApfgHTRh5uQh
	Rn1v5oCRvkTC2AqJDTOLuV+pHfMYWoo3u8ZcordwpXleDnpk9Otdc4ZSzHNKHttqIHx3QbWSDdj
	5Cx2AA+YdqBOFJ99ToQsqhxRmWh1XTPWzn2NakQ8cjn5virBkFT8KqR/Oy/gIUEWw5cAOTycJRW
	FCYxlCdRoYpseO7YLoaZAGmU+i8/JswUJqzl265qXjxUdFmz2/mPHS30CZ2l0hYFgr2CUcAGA0e
	ErncPkwo99NrdLFfbxMLeZWFpVFkDNkW2Y8zBNODAmvEaV8CBa3wOPZozpBPOfASVqwvtp95aBw
	cOPRa2QK40pp81szyPoL1zUVNXXEW6qPuNOgLfamtgVL7Dt/HtVXaEUO0SKaApcm47Br+WT2gSF
	X9Mw3BAKlfwa9ThkTp9Lag7fi3BvTyFP58vADaOOebf73i6um1T4S/kALi1B60Xkf9Q==
X-Received: by 2002:a05:7300:507:b0:38a:cbdb:3693 with SMTP id 5a478bee46e88-38b277f5350mr28156549eec.27.1798391738359;
        Sun, 27 Dec 2026 09:15:38 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm16920703eec.19.2026.12.27.09.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:15:38 -0800 (PST)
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
Subject: [PATCH 12/14] rcutorture: Report failures to write console diagnostics
Date: Mon, 28 Dec 2026 01:15:14 +0800
Message-ID: <c50b585625c28165d7c49d16e0bdbb69bddef614.1798390398.git.kunwu.chan@gmail.com>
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

When the filesystem fills up, parse-console.sh can lose a warning
before it reaches console.log.diags.  Recheck then reports success.

Check writes to the scratch files and the final diagnostics.  Count
a parser failure even if there is no diagnostics file to read.

Fixes: 63b29eaed6f5 ("torture: Make kvm-find-errors.sh and kvm-recheck.sh provide exit status")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../selftests/rcutorture/bin/kvm-recheck.sh   |  6 +++++-
 .../selftests/rcutorture/bin/parse-console.sh | 19 +++++++++++--------
 2 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh
index 10456ef54d7b..645194bfbff1 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh
@@ -226,7 +226,11 @@ do
 			then
 				cat $i/Make.oldconfig.err
 			fi
-			parse-console.sh $i/console.log $configfile
+			if ! parse-console.sh "$i/console.log" "$configfile"
+			then
+				print_bug "Summary: $configfile failed to check console"
+				parseerrors=$((parseerrors + 1))
+			fi
 			if test -r $i/Warnings
 			then
 				cat $i/Warnings
diff --git a/tools/testing/selftests/rcutorture/bin/parse-console.sh b/tools/testing/selftests/rcutorture/bin/parse-console.sh
index 063b3a00f18c..0f0b17f97b72 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -31,7 +31,7 @@ if grep -Pq '\x00' < $file
 then
 	print_warning Console output contains nul bytes, old qemu still running?
 fi
-cat /dev/null > $file.diags
+: > "$file.diags" || exit 1
 
 test_succeeded ()
 {
@@ -160,7 +160,7 @@ then
 			else
 				print "BAD SEQ " badseqno1 ":" badseqno2 " last:" ver " version " badseqnr;
 		}
-		}' > "$T/seq"
+		}' > "$T/seq" || exit 1
 
 	if test_succeeded "$file"
 	then
@@ -168,14 +168,14 @@ then
 		then
 			print_warning "$summary_prefix$title" `cat "$T/seq"`
 			echo "   " $file
-			exit 2
+			exit 0
 		fi
 	else
 		if grep -q "_HOTPLUG:" $file
 		then
 			print_warning "${summary_prefix}HOTPLUG FAILURES" $title `cat "$T/seq"`
 			echo "   " $file
-			exit 3
+			exit 0
 		elif test "$TORTURE_SUITE" = hazptr
 		then
 			echo "Summary: $title expected exactly one successful hazptr verdict"
@@ -189,9 +189,12 @@ then
 			print_warning "$summary_prefix$title" `cat "$T/seq"`
 		fi
 	fi
-fi | tee -a $file.diags
+fi | tee -a "$file.diags" || exit 1
+# Check the writer-progress pipeline as well as tee.
+test "${PIPESTATUS[0]}" -eq 0 || exit 1
 
-console-badness.sh < $file > "$T/diags"
+# grep returns 1 for no matches.  Check the redirections separately.
+{ console-badness.sh || test $? = 1; } < "$file" > "$T/diags" || exit 1
 if test -s "$T/diags"
 then
 	print_warning "Assertion failure in $file $title"
@@ -243,13 +246,13 @@ then
 		summary="$summary  Starves: $n_starves"
 	fi
 	print_warning Summary: $summary
-	cat "$T/diags" >> $file.diags
+	cat "$T/diags" >> $file.diags || exit 1
 fi
 for i in $file.*.diags
 do
 	if test -f "$i"
 	then
-		cat $i >> $file.diags
+		cat $i >> $file.diags || exit 1
 	fi
 done
 if ! test -s $file.diags
-- 
2.43.0

