Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390921;
	b=NntGJ1SwB/ogH1is06pvyvVfSvO2CSTqgNwMZKHeaWTlpCs2INBehi27vDvwrh/AioWy
	 IPKDbUr9wMFjRIeJEEnb27QAouTh8la0AHbnc1MeUy0lndxsjuuQfcPPvhEUz0LGre5nT
	 Pihe/mU4XPF6c+4FTW41yPRvm5PlTxLDC3be7f40afq/m8ewJpU4bBt9GY4HQoaJxOGeL
	 UdkOHS1OSSxnc29Si4VpLJq92rYRGRamDniZ4to22mXNCw2Z1JfnDvr99ZlkHAI0ovsWV
	 7zC7GFCztIQOKp6/JGQkk8nB3ZhPJ2Lin9c9S+vYk2wSkvIcjryWJKETb0wvbpV6Htw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yo0JRTLb7SGE44x2ROc00OCP4j2T8hAaiNU4+NNbvdw=;
	b=BqPB+J3qzI+9lu/tvOrrBgNntR7RH2olzZW4c/6awLrpI32c3hcGtaf3JcJFz65L2Voo
	 AZwmNybkhjXcZ4tIzpVscF1zjueoIDbbyUR1U/03Nb0tocpv8+yp9C4jkQYlIg3cdEIVJ
	 bPf3zw1Ij58m9C75upKKzIt7o3NjuKyaVZvNXZWrL2+mT6z5mGvwNvQHT4yz2Bzz6ZxLZ
	 jH3GX98Eideil7gtJCGhzLtcN9J5/pV+JpDSKsdiFdgFwWuI6vhEcXxKvDRvNmRxHBLlU
	 IgkPp+vG8BgYksScSTpKeSVkj32kd91H0qZB46zwhLC8Zgwzx5y37Sr4qP8N60EsGZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvic0NHH;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC5B606A31A
	for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 17:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC5B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvic0NHH
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so1855475b3a.1
        for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 09:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390920; x=1798995720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yo0JRTLb7SGE44x2ROc00OCP4j2T8hAaiNU4+NNbvdw=;
        b=bvic0NHHrEx3x96IQPHnMjgge+WYfS6hqrBcMzOBA1xdIF7Rvo/vZkKtnMEknSxxoz
         FTbbYCD/uHVnNVjOERDSAOCZ5tOxq7iwmp9tOsivNRbtZYbHU+VPMqdOPsMX5zvAnlft
         fMIBegfB4Tru0IFLcdV0dyWetYg9eNZXa/z0R1JAI0lfeKv30xYbQQu7LQEPMVLCn86O
         VyuCZ8F73/nPX9iERV+bA2n9wa0nz/lEkM0w4u/JmG7na1US3A7xghoGQolELxGiea67
         58RNzYrC5m7wRw6Kq11ynALdvNfouBxJ1sJfiSj4+1/THCBuNe3O/x63CbYImrgzclS1
         2gfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390920; x=1798995720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yo0JRTLb7SGE44x2ROc00OCP4j2T8hAaiNU4+NNbvdw=;
        b=hMzzmn39ct9o+zmoMAggG1BzsMPu0RLIGZpbXdKuL6uqGcdNUunzVflh3htmJWXIt6
         lmWZjMMHJett7c1Se97Oy3r8pjwlY/P4fjOg4st+mTksw/UYVE1u1QRSqe0L2+aqetTX
         +1JZHZ23xs9VgOxKyYSwuorgZAonrmytWg144nVVHDtdJJgOJaAhfEYRsu7g0sGentMB
         ztjA6Thqwazsb/AKbkkZKqT2CTY+fA0ZqRiC6r6gtgQyo9tRUvxu+ldXy+7RvnOjDeMh
         kq/ohGmKzPjTOQeY+WAb2EX/NGjY9DZ4LtldwEsUzRdeR/tfAQlKyu9S1krnkUGK7SD/
         08JA==
X-Forwarded-Encrypted: i=1; AL+hErFWrhujWflG2r9iZ76kF1sND0X6jcoTmHMFdquZH8VEVzdpf0feBj/CrHmqRqhZw9+rtlor3yrKV8ygh/5LXV0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEmxn8+nWIWQ5BDAz4M9KcsWgixQ+yz+oKTBFf/bjwAvNCYX5Q
	EzFbY4uYjWaIgYJ2Hcd2qzdzXb6B0oicRKrQNNMpctQ2ePt4tvSun+V6
X-Gm-Gg: AZFdTZecrJ41ergiGya8cG4QrH9saXcLNC9pDmtBlZHEC3NjMqk0wnL2x81o34XFpk8
	BZMPohi6hMQIYMoUuwqV1qyh01kJ1t+ymQgFD6XS+192DR/i6BjC/VaI6gzbTnDoKraI0L6ayqC
	j71+Fc6g2pV3Jz2U+FuUbLrQp8J4z9Mwngr20/m/kM/U7bkwhvfQE7OPpo6dvnJz2F8YUAJBtBL
	PLkQwCvKzjSEzIyQ4fjR/RW6TWurSU/9XUxZSfuBdNRk24FacbFHjDc/OVX7iM4nK6TC5TzDCzq
	k4EzBYNGyn/UPyQx36sEWoa4is6Ia5W0+jqllJnX9RDaSjtbqEFuyRkS9w7uF9/3bJYDpWhDyAk
	Yflz8fCCoQvIG/ULHzdSFvCVLqvLtOx6zRWn7sdTaZmc44Lx8pRpF9Sc3DLZTibAhUI3cQOIwaY
	c7LTaoFf/gyVX/oUT/yd7MTnDhAaJgIyW0QR1+or2+ADo5VhugZANBpGQqM3RGq7FP2/DEmuo+A
	LV4ytIzkgUPpJKW1nKKsUcR4lWa8AWeZ2mD2MWWHXUrZK1+ZuM+Dx7ykFHiZ7cHLHcIYw5sj5dm
	+xLq9WmmHaWOUlAyu/cQv9m4F+zwDCRKYrSnCedJEOMeGH3samonqhWCIMi+IyaupUlEUzNK2Lv
	zsR7nuYKXk2ZNFz8UIIx2YgmCYwLEujeoVo9RcV0ap6eZ8PZFWxAF4ZAOw1Pmar50wg==
X-Received: by 2002:a17:90a:149:b0:3bb:f479:e26a with SMTP id 98e67ed59e1d1-3bbf479e3b1mr7286067a91.11.1798390920290;
        Sun, 27 Dec 2026 09:02:00 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:59 -0800 (PST)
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
Subject: [PATCH 08/14] rcutorture: Remove the temporary directory left by parse-console.sh
Date: Mon, 28 Dec 2026 01:01:01 +0800
Message-ID: <fd7d29cbaa2c16fb2ef88ae6136888ede6893b5c.1798390398.git.kunwu.chan@gmail.com>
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

parse-console.sh puts its scratch files next to the directory
created by mktemp -d.  The exit trap removes the files but leaves
an empty directory on every invocation.

Keep both files in the directory and remove it on exit.  Stop if
mktemp fails.

Fixes: 3e9b009c168e ("torture: Convert parse-console.sh to mktemp")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../selftests/rcutorture/bin/parse-console.sh | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console.sh b/tools/testing/selftests/rcutorture/bin/parse-console.sh
index a6f1625a5996..8431eb509aba 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -11,11 +11,11 @@
 #
 # Authors: Paul E. McKenney <paulmck@linux.ibm.com>
 
-T="`mktemp -d ${TMPDIR-/tmp}/parse-console.sh.XXXXXX`"
+T="`mktemp -d ${TMPDIR-/tmp}/parse-console.sh.XXXXXX`" || exit 1
 file="$1"
 title="$2"
 
-trap 'rm -f $T.seq $T.diags' 0
+trap 'rm -rf "$T"' 0
 
 . functions.sh
 
@@ -131,36 +131,36 @@ then
 			else
 				print "BAD SEQ " badseqno1 ":" badseqno2 " last:" ver " version " badseqnr;
 		}
-		}' > $T.seq
+		}' > "$T/seq"
 
 	if grep -q SUCCESS $file
 	then
-		if test -s $T.seq
+		if test -s "$T/seq"
 		then
-			print_warning $title `cat $T.seq`
+			print_warning $title `cat "$T/seq"`
 			echo "   " $file
 			exit 2
 		fi
 	else
 		if grep -q "_HOTPLUG:" $file
 		then
-			print_warning HOTPLUG FAILURES $title `cat $T.seq`
+			print_warning HOTPLUG FAILURES $title `cat "$T/seq"`
 			echo "   " $file
 			exit 3
 		fi
 		echo $title no success message, `grep --binary-files=text 'ver:' $file | wc -l` successful version messages
-		if test -s $T.seq
+		if test -s "$T/seq"
 		then
-			print_warning $title `cat $T.seq`
+			print_warning $title `cat "$T/seq"`
 		fi
 	fi
 fi | tee -a $file.diags
 
-console-badness.sh < $file > $T.diags
-if test -s $T.diags
+console-badness.sh < $file > "$T/diags"
+if test -s "$T/diags"
 then
 	print_warning "Assertion failure in $file $title"
-	# cat $T.diags
+	# cat "$T/diags"
 	summary=""
 	n_badness=`grep -c Badness $file`
 	if test "$n_badness" -ne 0
@@ -208,7 +208,7 @@ then
 		summary="$summary  Starves: $n_starves"
 	fi
 	print_warning Summary: $summary
-	cat $T.diags >> $file.diags
+	cat "$T/diags" >> $file.diags
 fi
 for i in $file.*.diags
 do
-- 
2.43.0

