Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462572;
	b=exAhmbzO6R8g+Nfx1tGbvpEap2ahy8bJh9tt7jQbvMeTOaYz3s6vowllEeCyNQ+Z2S3D
	 EyldxNyg9uTwQdNtrcqkNvteEq6Jbb+hUg5jDHp8fy9+zQ/T+eaUcb1RX7Xa/0ltV+9JH
	 hiYzAF60Hn3vkQUosHdromjuP4f+GwtJtYudsqtiZgLG9hAqkIuPWTf1LsLZo10I89I5r
	 qHTQJwhw42giBo+F9aTm3L4prrvGt27e7IKIZGjYr/aIyosYN1LHswUhwFU/cLDYenPDG
	 omblvG9jGQ6e4nh1Z9kHv0ykQD1ri74h6c/nm2W59wyCMHREbx13qtMUzvcPqBm4ZWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lJ3VTYFiRXs5xEKWvq7wLTP4V4NC88YEC6QO05ssWu4=;
	b=hnM+2lpbzMq+OYUnlitccDx0/P/D+7iGG4qxDeXuCDZDpGtKSLl2vblz4lyUagIXSSVH
	 wn7ubPKHCFfuALAC+ladBxG9vxpX8JC4Ln3erFngO4N6+s4a7/VAyH79Boa4HB6lo1wu+
	 DK3dZ2tLWCCZ6A3C0HBQvJ/h47rLCVRbu6cTmEnzzMz7P6jEupY4IYAAbMxGgF9a5eAde
	 LxuKPBiCgCDEV0KGPcmnhiw3B157BxtTIc7YwpsH82Yh+rjqS+sqvLfvjaj+JznYhlq0f
	 OMxA+T7KzJEmx5Ty2ssCCKxxxxwQ5LDcY5xZFJVMvP/4KPdYxUurZjvxjiFovC1Gh0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6HEj904;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1661606A322
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 09:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1661606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6HEj904
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so11945195e9.3
        for <linux-kselftest@vger.kernel.org>; Sat, 05 Dec 2026 01:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462570; x=1797067370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lJ3VTYFiRXs5xEKWvq7wLTP4V4NC88YEC6QO05ssWu4=;
        b=Q6HEj904pfNq8aBKYlbC3ueCeVBlcuzKA3TqTwPRSZS8jcEQc/irgUHYDutS8kXgvo
         7VJiShojWqPwIiKbXwR6f5AD2n+GzIUwEc+OPpPGVCf/sYBCz9OH9ETUWXOmo+mMh0Hb
         qF/5f4n0YIku6sXU0ryjSLUFNkht7cugs2ZyXjboexSAl//5GeAqgZMFMphC8DKkd9lW
         cEFAM0qSg4y5/kQ8PjUGskTuozGPQpsw/IeQ913wCCkJur+XpmnefKVDYeZUg9ZoC1Vn
         ciXgRTCl6Xfhb3/U5eMUU5uTk4rPXFIZt842sYQs0z/nkxxV1beWZIdmAcRQt+Tsqgjs
         aQiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462570; x=1797067370;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lJ3VTYFiRXs5xEKWvq7wLTP4V4NC88YEC6QO05ssWu4=;
        b=dwrS/5WRq79FiWLaONX3YokRfvus6GKolkJy8AjTU0StpTd0jibKiyRG+K5s11+0pb
         R8FCs+s7ojozdvYji5COLsHXdwdRNN5j1cSNOqslgBMdlJdGimmiSjvsgvEdYY0VxwnQ
         C/X8FlVhipUCihVhKi5vGfepTJXxIAJi7TyhzYdsMw07uGdP+OSvX5D2iQfYF5XnCIa+
         N9fbQvpX2CHWRMGT1J0gD7Ab030zS4upquolzHInCUm3A/wIWMWOLyglX3ysviaOQNDS
         lVqlzmyD2w3oOtY29H+YkQUVKXWlN4mKrD/oobpfsHjD+zavfkF8U7QumlqV/zT/4Psr
         DEyA==
X-Forwarded-Encrypted: i=1; AL+hErHLk3zzZcZR0x1O47rSUwmCM0PdBMHYfj1gF3J7FdmnU6iKapmzcFuUaaVF36kZ/e4vWaz/kLYT53YMpbb2zCQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kO/pnbdvpJFNmwM8LCnYe6EDy2Ohywfr4SognoTPNVQbfUEaZ
	el3A4LvaDtl1FJ2BdMAUVT5Ty28OrYhZQC1icwAqC9mngCoyrld+iD8o
X-Gm-Gg: AZFdTZfBhLTtDynVxch3S1sIbj/7OK7MEVUyE1VLqm1GAB6OfsJgAGlM3ZhjUD4ATLV
	WO5FcaA9Yect3x5x7NoZwsvACb2kMz/q2WDLyummzT1RI6podVrOhwhxS4dWBKEyr8BgVoOd97F
	0b2bgCke77IAM1faYtMwPL3o0du+fJefIGp7ssL2ZPYB1hSomUAa2pM6S01rsmXQf1K2dujvPSO
	d87oriAtZNS+t6Y2ovM9dSuTF9iLuh4NI1IYq25EvaLO6OHhENXNIBjt8TM1juV7nZzWOy987IY
	i3QdMi5Vu5v69M09kLuFxeMToPv12Oy7kZjBMPoj0G2GmmQBreATKDaLtYhlGqQXYJLG0t/BgYv
	mMQg6iFuhRImZ2MkR/vkR/dAycuw/rQxgFVopAcqywellt7vhtg7+f36GBPvubIsAz4d0w9K+ql
	LOgBsSFFCeabLeQcTrDUtGp22CMh2HnWWgxflAnOUz3k3UU3xyfsXmFSa2kKYjTp3mU58H3d8gY
	A7Qka0R6KUfQPGr4qezKz5qimGtWTFny/iddO59kWsxyOA+ymKlhi0UTK9wmq+A6Pae2dZe2EN7
	P6F1uM0schGOgVN2v4viPYbHFBTTLeUqfPKpyh8JjTZmZaunQKbiMxsa7aWc5sP7ykHcSAs=
X-Received: by 2002:a05:600c:3acd:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bbeb8cafadmr82631205e9.15.1796462570178;
        Sat, 05 Dec 2026 01:22:50 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm219288115e9.15.2026.12.05.01.22.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:22:49 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: Shuah Khan <shuah@kernel.org>,
	Paul Walmsley <pjw@kernel.org>
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Charlie Jenkins <thecharlesjenkins@gmail.com>,
	linux-kselftest@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: [PATCH] selftests/riscv: Report mmap layout test failures
Date: Sat,  5 Dec 2026 09:21:51 +0000
Message-ID: <20261205092151.1904374-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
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

run_mmap.sh returns the status of the ulimit command that restores the
stack limit. For example, on riscv64, running the script with an
unlimited stack makes mmap_default fail its top-down layout assertion.
Even so, kselftest reports that run_mmap.sh passed.

Remember failures from either binary. Run mmap_bottomup only when the
unlimited stack it needs can be set. If that fails and mmap_default
passed, return KSFT_SKIP. The script runs in its own process, so its
stack limit needs no restoration.

Codex helped find the issue, write the fix and changelog, and verify
the results with kselftest in a riscv64 QEMU guest.

Fixes: 4d0c04eac0c2 ("RISC-V: mm: Add tests for RISC-V mm")
Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 tools/testing/selftests/riscv/mm/run_mmap.sh | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/riscv/mm/run_mmap.sh b/tools/testing/selftests/riscv/mm/run_mmap.sh
index ca5ad7c48..1e53f6bf9 100755
--- a/tools/testing/selftests/riscv/mm/run_mmap.sh
+++ b/tools/testing/selftests/riscv/mm/run_mmap.sh
@@ -1,12 +1,15 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 
-original_stack_limit=$(ulimit -s)
+ret=0
 
-./mmap_default
+./mmap_default || ret=1
 
-# Force mmap_bottomup to be ran with bottomup memory due to
-# the unlimited stack
-ulimit -s unlimited
-./mmap_bottomup
-ulimit -s $original_stack_limit
+# An unlimited stack selects the bottom-up mmap layout at exec.
+if ulimit -s unlimited; then
+	./mmap_bottomup || ret=1
+elif [ "$ret" -eq 0 ]; then
+	ret=4 # KSFT_SKIP
+fi
+
+exit "$ret"
-- 
2.53.0

