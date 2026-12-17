Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541129;
	b=xHDwMivf/j0/ZyRB9DFH+1XXlHaRzsSBjhcSwCeLQSSVuKoI8PxEOMGKZ/bSUQu/lHfu
	 7s4VoHc1OxW4OeUWQHUEtZYUEb6vaD1+xBk/dEDUuWRYjo8gHSt8dzZgGgCLPKiVmAY+A
	 pjiOwEIpblZez2clHa3Q+rmGL5k23+K3bbmpoubJVU15tn3dhhxxhpa9SNJAYZBXkUcEB
	 IOzQ50CvI70ofZBaTvlHVDKkLIhh057fbNblBxaFPNq/q2gJTIXhGBqyhB5R1KShHBhN3
	 /0YJ7WYxX/+kxqDpWPRuWv9NZDSDcm2bpIPNqEDRIRs6MoPa+U0+X0Jc1nVI006HQhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z6MmjFd18v69XsVupEZMB1uYPerhn29IEfoohnvskqE=;
	b=npnk5VdIY8rOTjW3QM1K09Jez1X/caBppbXhne5QVbyjfgapowfj7jHCaT2jGfu5sUXK
	 0gfYR7Odc1ht/Fldf1g5Yc2Fgx00DOoyXkwrTjHFkmCboLP+ydrQuFPxRLvJYIme03ugA
	 5Qut5Smr3qEAGXHGJu26K4C7Unk6toog/6aH+9d5XsV4H0w6m00ap5DmXzZrC/foV8eGf
	 Qm2Umur6oWJ+PYwTroj5pJIuohD84GuPCv36xQkfEvt+FMTGVF7w5ERrDoFpYNWZdPPrB
	 +TbDk7SxlPrapcCFvsJwvqRjuqE+eIiIm30tBHKG5g4O1PM69b+ApR2CBo9L1WMC4GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EqdFiD63;
	arc=none smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333A6606A32D
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 20:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 333A6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EqdFiD63
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7d1c50fddso2582437b3.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 12:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541127; x=1798145927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z6MmjFd18v69XsVupEZMB1uYPerhn29IEfoohnvskqE=;
        b=EqdFiD63CICfX7zCgsXZhjnDQjiFH52uga3UTENOCQ6VpiOnKwz+kq+zMKWERkcWHS
         UPVk03S2UgZrzEHKzut4NSsO6UMWymGorEa2/Iw8wplX6scePv0MAGKBBMUtVRaPuzKe
         WDb009hL0AUMk8u0Mnx2/5ELj4LI+cdjSKwvRLbyg8G09dPQp9mYHS8Znmkpn2/qu1uM
         oXMwJAo0blHUhsdPtDkrM/uYpnNkcHDGmd2EXSl8GYCqro519mP2ASXyz9T3mLWFnTYV
         vPDyE4np131vp1kuIsSlq6JxVONte6cQDSv7VbGYrg96ZaAcQYi8yQP1HasvCZotrIIf
         YdJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541127; x=1798145927;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z6MmjFd18v69XsVupEZMB1uYPerhn29IEfoohnvskqE=;
        b=FFQYOBIV+25Oltz8+sN02VMksn25bS/2X0VeULpjtPjDfu33nVbAGOpjUMkTgHTNV6
         GToelCNIa4GrZdg+VPYFI8aH+Pzt5jjEgTKRjTVMwkreSv0dAoMIvUkvIUnrliX6BRUZ
         A16hb1UlWx6g2d9MfTSsBM6rmTcyqszIwA7Q5K/mg7qSGS0vy9Vo9nb3nVEe5WEgm8TU
         q13F0pSXvyWCvey805GheDgbWufpCtkLh2dAhcX8Pm1JXrsATPbPwuDvwJMY34YEHG89
         64ZWg1JYOi9D1/GvmftCByKiyFmei8Q6P56pHGkuEtkDQLbOV01oRshP0MvERYTvPxlO
         jznQ==
X-Forwarded-Encrypted: i=1; AL+hErFLtcTM7QC8RHvPNJpK4XX2iftodHyGcN9AslXqvdLSi+Ul11a453xN66P52JVEK+SGF/l2vrWVZ3vsYtwjZes=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHFnza+tmKafo9bdMUglegZ8FZOooTLWFKDD2rje0/spKaa6kz
	+xU8vpEMcBmp3G73Me1Jfm6ByEL2kW8wubHP/eHBgeY+6qpNnTcMXK4=
X-Gm-Gg: AZFdTZdo/UcYffBayZ36saT2bpyYl/JkhlLKku/flckfRw/aXYfeSTSkOfNEkl6EsEu
	BP66kK5Tk45g9UtjB5WvQlrzlBKXCQtb8POwmsU4LBHs5wtOXWTnNl759Q1f604lMJjJ7bnVViZ
	1O9V3yI+Ka+mAyob1oNsT0vsTDdeUusHwrKDyaMw9ouByU/d9BacFemBaxj+NW47lHfABfiLBnO
	+MSCX9qSS7esXIbB/m0G4MvX17rEq4ZaaIMYqhPjECo7uU5RLP0p4wiJCdhjlX4nN8nQAHCXhDo
	sII2olrMImw9z5M4PlGqXxD+g4q2OeiZgONvaszg83C2joGwhP2KL6RU9sB/sUBG4Fmf9uyeOOG
	dR2uOIQeUbaE+Ecfq+7nd8IuwPzTWPXzLjPe3GuMgV/d99yHeN/rr1w+Rw0e6A0pxiSk+Pi/9/y
	2/5FptXq5Vg8wfRYAblmPSweuUnDJ6OYZH7HvEbk4CzmhwzJH0ro+Atlk4MHhq4Zw3DxZmWhhWQ
	0wr6WwnEumPlQK9qI528ChJBwrpH5BPdqg3czTPJ5EoGB3/c6uLiNSmz0OHIu3IrpmYUp0loCaS
	iyECX7MJRSjoKws5ObkiqlfhNCuKXZ4WBfPqqdaRqooW8qdFKtsJiNY5fTSLY2vc1YqWYRnzyye
	Kmwdbf9c6B1l3296pIW4=
X-Received: by 2002:a05:690e:13cf:b0:67d:a7fe:a90a with SMTP id 956f58d0204a3-680bd5b708emr1681682d50.79.1797541127174;
        Thu, 17 Dec 2026 12:58:47 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:24ea:629f:b005:f95b])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680a76a7dcesm2435802d50.23.2026.12.17.12.58.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:58:46 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH 0/4] mm/damon: harden report queue validation, accounting, and tests
Date: Thu, 17 Dec 2026 12:58:41 -0800
Message-ID: <20261217205845.42772-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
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

DAMON's global report queue currently has three gaps: busy submission
rejections (-EBUSY) are invisible from user space, empty or inverted
address ranges are accepted, and there is no KUnit coverage for report
submission or queue behavior.

- Patch 1 counts -EBUSY submissions and exposes them owner-read-only
  (0400) at /sys/kernel/mm/damon/admin/reports/nr_dropped with ABI,
  usage docs, and sysfs selftest coverage.
- Patch 2 rejects reports with end <= start with -EINVAL before
  timestamping or locking (without incrementing nr_dropped) and updates
  tools/testing/selftests/damon/sysfs.sh for empty, inverted, and valid
  ranges.
- Patch 3 is a preparatory refactor for patch 4.  Submission and
  lookup currently hard-code the global damon_report_queue, so tests
  of ordering, wraparound, or busy accounting would disturb active
  producers.  Extract static damon_report_queue_submit() and
  damon_report_queue_exist() helpers taking an explicit
  struct damon_report_queue *queue argument, so KUnit can pass a
  private queue instance.  damon_submit_report() and
  damon_report_exist() remain wrappers passing &damon_report_queue,
  so production behavior is unchanged.
- Patch 4 adds KUnit tests for public range rejection and private-queue
  timestamp cutoffs, ring-wrap replacement, and -EBUSY drop accounting.

Verification (on mm-new 14b95caa9960, x86_64):
tools/testing/selftests/damon/sysfs.sh passed in QEMU.  Concurrent
NMI contention was not exercised by the selftest or the KUnit test;
instead, KUnit deterministically models a held queue lock on its
private queue to check -EBUSY accounting.  That is a coverage limit
only: submission remains NMI-callable as before.

Ravi Jonnalagadda (4):
  mm/damon: expose busy report submission count
  mm/damon: reject empty and inverted report ranges
  mm/damon: factor report queue helpers behind an explicit queue argument
  mm/damon: add KUnit tests for report rejection and queue behavior

 .../ABI/testing/sysfs-kernel-mm-damon         | 10 +++
 Documentation/admin-guide/mm/damon/usage.rst  | 13 ++++
 include/linux/damon.h                         |  1 +
 mm/damon/core.c                               | 71 ++++++++++++------
 mm/damon/sysfs.c                              | 10 +++
 mm/damon/tests/core-kunit.h                   | 72 +++++++++++++++++++
 tools/testing/selftests/damon/sysfs.sh        | 15 +++-
 7 files changed, 169 insertions(+), 23 deletions(-)

base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.56.1
