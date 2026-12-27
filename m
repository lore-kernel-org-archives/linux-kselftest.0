Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390928;
	b=mcgiv4zUlkXOZwsIFPkH3hbJFSnhGGzBgatjDChtHcxXDoUK4hsi6WHBnw9+IA2nabJB
	 U6uGcPx/Byz5e7V/hxsRGlnT4HdMewdBMkJp4fELyoKss4LRxhuZpHkkduO7nHAj47ybu
	 r1fvqaBmRTHB9scHugqVzhGVx9Vo1QDoTxNNN0suBirexfC+WT5vzQE6NyMGMk2kyKFpi
	 Jzv2P35kao+xbayI+94d1J1rHBvKKOuVTDJ45JC2Djc1e2orKK6k8z9C/DvtTt+yGdEGa
	 q4PjwLwVVhPRAucBtshvH0e2b0VNjYR0bRBEKSrETCGkoB2k7AgxL8Gmbf0iUJ14L7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1YaJT4B2ESU4Y8mxvIewmT33XZJBkGNNKCU121G9Leg=;
	b=QwGIlU9jvJGjarTjVJ08qZ75UvSXm82J0ZdBCIiFZM9/HhqkIx87eMXjEQ3n1yVElF4U
	 IZzjhuZJI9snhwb9Iv5ANh+/v8X0KfyW4lZxqxvvK2B+AEUlo5LZdtrYkiOmsGG8Lc6q/
	 e6JzK73eDFpVRS2IjdvbpWBfx4hFDnrTGBJ9RkRoiwSySKH36tq8TIwaLcq9G/oRXqoc3
	 6/pGz4y8/zxO3kxCrebN5EglRoZqnyoNkOhzChJTr3ew/N+v7fMpXIJiDV8m8q6K5X1yG
	 C1hwhfDjqAXfsgGLyc6DWwITicyURvVQipMLD4hSv+moL6dR+CCfdyjsL1kyq9looVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yn2Qwe4M;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8709D606A323
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 17:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8709D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yn2Qwe4M
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so2042021a91.0
        for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 09:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390927; x=1798995727; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1YaJT4B2ESU4Y8mxvIewmT33XZJBkGNNKCU121G9Leg=;
        b=Yn2Qwe4MQW2pv4Vv3L6+DW3zO99AV2ITRUBYf7j9Ja9arft4opOSPHSvl+8Fu5Rn3S
         YGrSQuDgG65ETr/U+gdcGCNEkmLJNxn3MkmX1/Ft+Oza19hARAs6x5nxOVh2J8K/OtgI
         VXkWyJKpimkJMfo3N5UdpAtHWYbo7wEQgDg1hjSTTPrbwas2/Xle0vEthW7rrAqAWLYR
         FYxwpnRKsRY7V9g1LTS1DDIHeE8/ouu4J6yJU1jF5PgIWGBwuCPvr2XAUWzW6zbQra45
         zF52Y5PqO4bi37jnh698a04uaExP1aj5D3nKBpBDdxFfPCPE20c80g7C73zcF+sq3J/5
         fJzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390927; x=1798995727;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1YaJT4B2ESU4Y8mxvIewmT33XZJBkGNNKCU121G9Leg=;
        b=Tgv7JOLXhVxhqQJnitOac6EeyD0vz2NY4FKhbH8NMStZ0nfJkfYwfsa7IXXalYMGfW
         SNR4zTbPi4kj9CgzWv9vATAsjg/uvzGmAC9C0BuGhNnmp5/wy+kzuEZ64ml9B9Eb57rm
         4EWMNTANjHxQm90o6D4NpqzYZj3HoUs4/xlKmpHegJPvKpvbcwnqj5rSkqSrtKybFeHV
         iyVlKnBqD+nsD0bPFtjbN+FKFmkod9irK5cMKqDWnjAuNAxORR8T4cgCUUdboYUIgML/
         aEGjJMJ0GcUyOBStq5mVh5XS4hBOglqQqpOHZJpoKA281ygES+wuJpU1IOhjBK348tuQ
         MI3w==
X-Forwarded-Encrypted: i=1; AL+hErE12fIdq7q1Hv4UlcbP4AAGVyT9UaZNU21Qtswii5sZ/tCOonFhFQI6n9ewJGSDZpInaz60G9dYvZmBvvDdN60=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEoTWFjikJyCCIRsX1r/NepuRPsoaMTVL0NxSZGx+Oxv/DpzoA
	PZVLaV8sdLqUHL56P8AKGbEFDallOZKbsbmQ1aUJH7Q4MB6dbVGYpaVW
X-Gm-Gg: AZFdTZc9qqjQpbttSQK5Xj7kwfpuiECm/w6S3kQPGuyaggNHbns8vhAICyQDwtnT0+V
	ndeU+xD06mRzGDoslXlzUG6SkelhTWO4zZGPEZUu3mfz9fIMfMn0ue9nQ0Svhcr0XeWdCLR6UL+
	kaHL+8yid1LnoFgQAsznQ7YiTB5x6Xp5Y1Hj6hXziWmiwgtEzw5gKZN/Z7bFhaCwCFi4DbFrckY
	KygURqUtR0uAF90sTPHOWDAmUpwrG8QQMS54kPE4DEUdkKAYY1rJ0LMB4I5Q881fD/lBYyAcOby
	499xXExFZNpvVK4qzCxBdPx3fLs400E3dNYBZ98cVb7G3GchZPURQsVrThO+VAQkXNfZwFfJxRR
	b65wH4FCHhb4LYwI1lRCBQy9Ni38yoknQpkPT5i/trjjfvp41MMVp98eVCp3hXRRM8WucJ9TYaO
	dAC3hB9qls+dR0YmKb/QikeIiON/0xlaYfL/xM75z84pdowsu8N3HqmrGuHBnYP0Eu5Hl9bxMkP
	SBsA7CD3wb6yozbY7X2b+GWJrPKDRJrCjuyKAHOdpLYMdekLdxxIAqeYbjLs7wI3fgugr5QSumr
	wYwvjq3d6pBnPcR+xWfCcq/JELXdvibamcvQRi+biXzQIY0+67lKDxmEVDlsKXuTe6oLSazLr9w
	QkhVUyjNOPzHK3+/Pkc47uC2Tr7iBX0d7hS62m6lH9pnS5EgCQh/MBe3B77+6IvKhkWKOIWAyaF
	CwBr782tLu3Do=
X-Received: by 2002:a17:90b:55cb:b0:3b9:6981:a244 with SMTP id 98e67ed59e1d1-3bbbbbcab1emr13580437a91.62.1798390926620;
        Sun, 27 Dec 2026 09:02:06 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.02.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:02:05 -0800 (PST)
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
Subject: [PATCH 09/14] rcutorture: Require a single successful hazptrtorture verdict
Date: Mon, 28 Dec 2026 01:01:02 +0800
Message-ID: <a837215d0af56958931a9411e71fd89102e5bbd3.1798390398.git.kunwu.chan@gmail.com>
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

A stray SUCCESS line can make a hazptr run pass without a verdict.
Two concatenated consoles can also hide which run succeeded.

Require exactly one end-of-test line from hazptr or hazptr-stack
and check that it reports SUCCESS.  Allow the printk priority,
timestamp and caller fields.  Print a summary on failure so
torture.sh reports it.

Fixes: 7fe384584d73 ("torture: Add a hazptrtorture.c torture test")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
In patch 11/28 of my November series [1], hazptr.sh checked the
guest verdict.  This patch moves that check to parse-console.sh
and also rejects duplicate verdicts.

[1] https://lore.kernel.org/r/20261104165504.2430480-12-kunwu.chan@gmail.com

 .../selftests/rcutorture/bin/parse-console.sh | 47 ++++++++++++++++---
 1 file changed, 41 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console.sh b/tools/testing/selftests/rcutorture/bin/parse-console.sh
index 8431eb509aba..063b3a00f18c 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -33,9 +33,38 @@ then
 fi
 cat /dev/null > $file.diags
 
+test_succeeded ()
+{
+	if test "$TORTURE_SUITE" != hazptr
+	then
+		grep -q SUCCESS "$1"
+		return
+	fi
+	# Accept a single hazptr result. Strip printk fields as in kvm-recheck-nmi.sh.
+	LC_ALL=C awk '
+	{
+		sub(/\r$/, "")
+		sub(/^<[0-9]+>/, "")
+		sub(/^\[[[:space:]]*[0-9]+\.[0-9]+\][[:space:]]*/, "")
+		sub(/^\[[[:space:]]*[CT][0-9]+\][[:space:]]*/, "")
+	}
+	/^hazptr(-stack)?-torture:--- End of test: / {
+		results++
+		ok = /^hazptr(-stack)?-torture:--- End of test: SUCCESS:([[:space:]]|$)/
+	}
+	END { exit !(results == 1 && ok) }
+	' "$1"
+}
+
 # Check for proper termination, except for rcuscale and refscale.
 if test "$TORTURE_SUITE" != rcuscale && test "$TORTURE_SUITE" != refscale
 then
+	summary_prefix=
+	if test "$TORTURE_SUITE" = hazptr
+	then
+		summary_prefix='Summary: '
+	fi
+
 	# check for abject failure
 
 	if grep -q FAILURE $file || grep -q -e '-torture.*!!!' $file
@@ -60,7 +89,7 @@ then
 			if (normalexit)
 				print sum " instances"
 		}'`
-		print_bug $title FAILURE, $nerrs
+		print_bug "$summary_prefix$title" FAILURE, $nerrs
 		exit
 	fi
 
@@ -133,25 +162,31 @@ then
 		}
 		}' > "$T/seq"
 
-	if grep -q SUCCESS $file
+	if test_succeeded "$file"
 	then
 		if test -s "$T/seq"
 		then
-			print_warning $title `cat "$T/seq"`
+			print_warning "$summary_prefix$title" `cat "$T/seq"`
 			echo "   " $file
 			exit 2
 		fi
 	else
 		if grep -q "_HOTPLUG:" $file
 		then
-			print_warning HOTPLUG FAILURES $title `cat "$T/seq"`
+			print_warning "${summary_prefix}HOTPLUG FAILURES" $title `cat "$T/seq"`
 			echo "   " $file
 			exit 3
+		elif test "$TORTURE_SUITE" = hazptr
+		then
+			echo "Summary: $title expected exactly one successful hazptr verdict"
+		else
+			versions=$(grep --binary-files=text 'ver:' "$file" | wc -l)
+			printf '%s no success message, %s successful version messages\n' \
+				"$title" "$versions"
 		fi
-		echo $title no success message, `grep --binary-files=text 'ver:' $file | wc -l` successful version messages
 		if test -s "$T/seq"
 		then
-			print_warning $title `cat "$T/seq"`
+			print_warning "$summary_prefix$title" `cat "$T/seq"`
 		fi
 	fi
 fi | tee -a $file.diags
-- 
2.43.0

