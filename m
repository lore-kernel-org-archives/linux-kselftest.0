Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798271700;
	b=QOPe0JsAcAkYBlQaBUwUfFQXu3aR0yR/1qKsC9XXZYz5brgf8CGFWyerh4QSTgtCcqOz
	 SFYfgDOtzIow7dPzK1gDmA2amRfKpDGHQTshYRrx8K1jF2M6nQZcq1RAZLZZPcs2UDgyD
	 TXge1w2jZ43Ccb6eDDPqdFx6Rt2ruyP/wO9AQ2SAdJvHI2iD3sB9AbtVZFszeZ6R9ricT
	 9QdVO7e6RDdr/LgnZh+PK7ErmYBS9bRG/iYdD3izmCWXCX8xT31yWhf02s0w02mjB2OZi
	 7TSsvd92HBndNKnPswPVZRwUpkpZU7aNf34igSD94pQyuWkyDZFnOlpfEUHPwJwyX0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=93JHsBe823Vuxh+vBKSipx0w6pVdisTWvdsQm1SvQwg=;
	b=iiDRps8GTdYTghVjq6etNoePK0agHPS1vAz1XPXJdZ609fvicy808nJ1InKHSV6q/8uq
	 O2lbcndKQBk8d33Ou7q5VLXSMrRIFoLmHCS3CJyAkPjabr1dGz1g7TQtDXuf9UjZHMvmP
	 NbZ/Py4bnohPhzeUIUE+Fnq+iEdx/43NPjpzf+Wid/JONV0uDdLqZASnvdR387sjWYAZk
	 LI72K6WBHZDkeDaMO2aAW/+rINWYBLPj+452yBdU9/xNMqYFfaMAlJULnbP4nbHLZPcKA
	 wCVAy3m2In3MyLSabyaaf737Rje9CzlCVsEkpYmU4oTxtKyZFkqe+/gozE2QxERHaaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pV32gd7J;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E103D606A327
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 07:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E103D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pV32gd7J
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so27359695e9.0
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 23:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798271697; x=1798876497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=93JHsBe823Vuxh+vBKSipx0w6pVdisTWvdsQm1SvQwg=;
        b=pV32gd7JZBlAuOxWyr6UxCjept3NbaJm20spp2iRpF77HRznJfqsq3wmWXvHZP3lHn
         t7OXvDLF6qXrhSg1YhbhWzRcqBDXRDZKjjn3hNOxuMDEsVdNQWCt+MnFOytEbFrDHFCD
         yOVkjhgrDb5cBVoaqa5ixK3cm4q638En+PhOQUwKlUhc+p/Kvg6FS+XWtcwoFDgI3D25
         skWjZTeLpvlHVXjB8mYxzo/y4M0AkXX+jxfmJui45eP6gZg6yk42C2ondoF1X1ApvcSc
         /u1wPkx4DEh+3Bzu5GW2sA63C/vvtjU9tn0q4uwCj7s+VTrtNE90c54ta495T01MXQNj
         qkMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798271697; x=1798876497;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=93JHsBe823Vuxh+vBKSipx0w6pVdisTWvdsQm1SvQwg=;
        b=UJspKjWvPo0EPLGjcSWENNOAidc6b8JovhzwFSTeuw0M7CBmefMCwWGtF92S4lAvB+
         uCgtzcaK+xNUlWztn147wES7GC0Qq7WT4YfnuWc71tjxi4WHOWMVesg0J8UnM+4i2H1P
         w8exDqesVKQDWRNB06/YwDZDjnte0UBl8MZqnX7O8MThBtWZYEuroGvCl+78lH+XroTs
         xJB5tp1fYwdjuS22koAuQnRhWvVQ9D5dlfz2XNNuj7LlJyq89b+d03ju0rOx47aZP0y6
         ZagW3hS6ihimhNDYtizTFnjFmDtN6h+1chj2b1pMN3H7nbBno7FZWKk0wtCzkQzVQulI
         ZUNg==
X-Forwarded-Encrypted: i=1; AL+hErF+jQjqbqnHFwmk7+thwr2xYBcbt8/tQ/SBClFTZkwq48IgUYV/HwWVfIfdrmbD5WG255M1oqSlQslrKQDGC4w=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7iah/2piEQs78io3RMVT4RsDhHPaarbiIlEORD5w+73r9t86+
	OZM1jiFG36gGjp0eHZqvPaZbdmYEkS4Z59n8aCgiE0VBaa/hphTlV7cu
X-Gm-Gg: AZFdTZf/ZtMkf5CmbRQYodN/1OPLmvls/Fzich8/LMLAr6ZGI2YwVFRRCpNWjNlvkvn
	sgxsBGFw574OtxVSMUVzGgxWL4OaVfIGZXT59J71LOu8F1AZwNwquNafwaDJ6QK9VSdOVzQFASR
	vTa2jUzLjULCZdWMMEz59h/avrDeQgaTfvbjtr6Ps5hxWjYXSKMWfHCk4DB0l0wnDpIO892DZPT
	LTYeIEV1WwhUa7od76kQlA2lOvip+P+qoaQsMFr4uRBPASeDdh2kYUFYeOc4ifgkdSjeDzukcwS
	uH+qotA3f+trZ4kabBzWaj0clEmqmOvd+AMknhDQPIlyP3iQku7tnjrblGmpJSswPjtmjuZpNva
	RhZgLv5u+waLwXnbH3ahDJ7RdFGwBjQb+8hvHuAcBDtFBUkmXRFyowzTt5wEEYG+U0rGRKwk4Xx
	+ARNVjbe7DPNglJSa7te5vzvFwZgzo1SVTtmNBjZ5CNCj7SMZCnq30faAsXLi87scCCXow/TUVi
	l0VYsugnIMciUPwuFsPU2P9brC9OepPHLync2T9aEVGvRbmRKY+oddX82YYKhzdBpzJ04K84LEf
	EgIziFX+qXnwmc/wu78Oq2osvPdvasMNcB7iFuj0lwtIPkH70dVJPUUSIL8/S0GNXYiBka87qwE
	+6QcRllL2xhFUKzf94oq7hOk4+wUUQ3tuuHXDssk0if+H+wjZJ9h+pi4S5lzRiDLSUfHquUrOIJ
	KJm7ARJSKs3jjRpz3KPxhTXnnqzjASM/LAmiigP46UN0NwnEBYaufPDxA=
X-Received: by 2002:a05:600c:3e0e:b0:4bd:d23e:5aa3 with SMTP id 5b1f17b1804b1-4bdd23e5ed3mr214464735e9.15.1798271697212;
        Fri, 25 Dec 2026 23:54:57 -0800 (PST)
Received: from localhost.localdomain ([31.223.72.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm396521875e9.1.2026.12.25.23.54.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:54:56 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Logan Gunthorpe <logang@deltatee.com>,
	ntb@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] selftests: ntb: wait for the MSI before checking the count
Date: Sat, 26 Dec 2026 10:54:45 +0300
Message-Id: <20261226075446.55545-2-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261226075446.55545-1-kaynak.oguzhan0@gmail.com>
References: <20261226075446.55545-1-kaynak.oguzhan0@gmail.com>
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

msi_test() triggers an interrupt on the peer and reads the peer's
irq<N>_occurrences once, right after. The trigger is a single
iowrite32() to a memory window, a posted write, and the interrupt it
causes is asynchronous. Nothing orders the read after the interrupt;
only the time read_file() takes to start cat hides this. When the
interrupt is later than that, the test fails with "MSI did not trigger
the interrupt on the remote side!" although the interrupt arrives.

Seen with a virtual NTB device in QEMU, in about 1 of 40 to 70 runs of
the script, more often on a busy host. In a separate loop of 96000
triggers, 175 interrupts came after the first read; none was lost. With
only the MSI part of the script, in guests running in parallel on
qemu-ntb [1], 9 of 300 runs failed without this change and 0 of 300 with
it.

Poll the count until it changes, up to 100 times with 10 ms between the
reads: about a second locally, longer when the reads go over ssh. An
interrupt that does not arrive in that time still fails the test, and so
does one that was already counted twice when the change is seen. A
second interrupt that comes after that read is not noticed.

Written with an AI coding assistant (Claude).

Fixes: 76ab785e7396 ("NTB: Add ntb_msi_test support to ntb_test")
Link: https://github.com/oguzhankynk/qemu-ntb/tree/v1.3.0 # [1]
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
 tools/testing/selftests/ntb/ntb_test.sh | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/ntb/ntb_test.sh b/tools/testing/selftests/ntb/ntb_test.sh
index 020137b61407..321fe0603169 100755
--- a/tools/testing/selftests/ntb/ntb_test.sh
+++ b/tools/testing/selftests/ntb/ntb_test.sh
@@ -455,7 +455,14 @@ function msi_test()
 	for ((i = 0; i < $CNT; i++)); do
 		START=$(read_file $REM/../irq${i}_occurrences)
 		write_file $i $LOC/trigger
-		END=$(read_file $REM/../irq${i}_occurrences)
+
+		# The trigger is a posted write and the interrupt is
+		# asynchronous: poll for about a second (longer over ssh).
+		for ((j = 0; j < 100; j++)); do
+			END=$(read_file $REM/../irq${i}_occurrences)
+			[[ $END != $START ]] && break
+			sleep 0.01
+		done
 
 		if [[ $(($END - $START)) != 1 ]]; then
 			echo "MSI did not trigger the interrupt on the remote side!" >&2
-- 
2.34.1

