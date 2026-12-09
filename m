Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807434;
	b=DOT+ZAW4IkMGL4WZs82AVuhJGAJ/xGnYrLROJHMUUaeH2Jdkl4zP4RvL4K4Sqxr9Yz2m
	 Okh+a17emg+jCOe29h6nWviaoj1j6t/K5sKFHqhRKltK9M3fxfvwvixLAxplVPdAGqqX8
	 geFvV1eMZzQsr5Fg5yvUXgNxI3bbB47qsqFaWnNtdrfgFmkU6+QR0s7fdmnKhVxezdF0C
	 JvyBm8OhNRNlFSRemb2Zu4XrXnFS9b2enb8GXDnOI29PR0k+wr8kqnFuoQEmH2sis7Nzk
	 0q8dyOGVNEMPopSH/m2HknRjc7vvRovT36D5Zty596BXb8YUjSu0PQdIGfWyVWn8imA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Sx9anzbn2xmmAMc2jaXj1RByeDxtsp1+JpDBYGtINQs=;
	b=ESQ5XHzmhXDC92XyMxEKrvNxFzEnodTMq/79n3TWYckaS+fxBLvJQ2LqLn7oIrpurnJL
	 WHv/4p8+sucGayYt/b7awXAsq+SnrtVnljazz1rnBLaXRJLxO7xCw91ETKyKZkTvV/mM9
	 Tbi8ocjIDnwlOroFXh+3/6he6BNGfJJV3UB3JxE/U1jz8heQKdb1fZwN5RMp6BxQzRM30
	 ciI5g8dKiv4pTeVEENyg3zTlkd9LQdsXoXWeWYVjgEVKyRLE7lkXiHy8DcG/yo00gy1s4
	 oCGsqovrGojSnPhi1xcIo/hjOID5FtHxdX8LgEN18aIWt3ypywL3lyilAPFw8qfykHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZjuDiYt;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC9F606A330
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 09:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CC9F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZjuDiYt
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so1278345c88.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 01:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807432; x=1797412232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sx9anzbn2xmmAMc2jaXj1RByeDxtsp1+JpDBYGtINQs=;
        b=uZjuDiYtvM12s+8xGY7IJlUviq2UDuZ5FYvZ1Y0tyJ749N8EULpy18DZQv1EJaCIbK
         qOwEvgdnZQJvHj+pgl18kAk3VmUs0Z7iiSceDxa71bQF4Pplh0E/Y3So29FyoM0wtQ9w
         ORE8uGo3akEiwocfgvNkF4NoiGP4wwt7XolH37WzeHGkbltm3TpJ2QDj6SVrLnfPXvDc
         J/zAugQByjpZhz3I/iVh5UQ1GAAN1CkTYdQj57wZ6IyJXGNp+7eVHrMAoso/kH49zaIG
         /PpHNHdXsKwXI7PYDOrrC3s5J8ew17Co64HdP+vTqm9xZ/G8k2iKfC4F+PQXFzhwlBef
         J3oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807432; x=1797412232;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sx9anzbn2xmmAMc2jaXj1RByeDxtsp1+JpDBYGtINQs=;
        b=pvBi3SfT4GL+zzUPpHIBlFmjCVF6THAyAlhAP0dgUx9ob9RqvFucCXR976LBBOLmHB
         380ydTtfIj93Kxkk7rOaBUQX6fvBhNeVWBNhTVVJ1S3pcZQg9UuoeheIVVcNhmv/TS8A
         vJOUmECKv1t0SZdxQMJfvYvwqIU6xlSR89klBcDIFYJ28fEuPXYt2gHHwMfNdemQh51T
         yxlOSmHD/aSP2AYf8gJT6BrFdpDMZuQyJa6yLSiecS8643byET8046PZ/43VsTa1bpEx
         qkepYhbiSG9QM4++x/DM0zzPgwzDR2h9NICftuMagqlLfBLvNHkjHGEgbM0ze/uQFTcN
         Myaw==
X-Forwarded-Encrypted: i=1; AL+hErHfVECkVueK4qOg/gAFqJaeHunBd26Y7WvD1x+aiFbUqmUX2r7P9Ss0G60W4jvAUdC1kvj+kqGXYUvEgQ6hehs=@vger.kernel.org
X-Gm-Message-State: APuU4Z91CW0zVuD7Ripk9/fzojpDrI4Epnor/+i0DwA2RLoumvg42M3x
	n1sNXJTrPbc+/W43cgpJt6M0fBNyka5bAJVHSyAXPcAgIwA3hKPFmhcy
X-Gm-Gg: AZFdTZcV4d7qu6ts/LhnHi1RvYnDATpcaICFz/ujBwdXVTJyLXZ2CBCg6y7omWloSMJ
	Ui5rydobuiuXh7zFRFicWjm1vW0OQkVnzBwr/+aAUrl0JDAkQIhVAgiPuu2mFmYixH/MdymqcHY
	AWgjKqiDSQ6CTDrLSei78yCI8rzR7aVgkyHr7Ct9teQJLEECbn3fRuFE61i8PJPBEmSNJ/1Ko82
	llcmVoncT59USTFRfHDBpgBq//VoyIE/jsMi5Fcyjtzzmymhn2yMZx3GdlWntNvMfJ0hzMJD1Xp
	hKHqMwDOoVPi9Vl/JlJ6D2CwsUHzs+xbKuJmT2eRHe7lbyZTsY9IIIhUoggi99LKnXUu6A4YOPw
	iZcPESP+jq3TN9NTmVw82FtEjkONPeU2To7TWrSmcattu7J6Xt+zH+E/LpHjQp0pJg/Q+zvdcwJ
	8sqivf3oI+IByZSnHAtBiQFuWMaIrs0W+FZgYb80/eZLsz4oKLfulJ5Ty1cL9xzLi93rJp9NKSu
	DC3OYmrosGmXRcKOmmeYuqHddICMkgi21gKKmcDuPFZd0j/dgeO3J2ypBnnQ/WB5PLFcA2dJK66
	RzP+0cevuq5yCDcxUd/L3Qg7JNPrtr/ZYsAqVMnf4Q==
X-Received: by 2002:a05:701b:291c:b0:1b3:b8a2:825d with SMTP id a92af1059eb24-1b5fe7554cdmr1928870c88.3.1796807432455;
        Wed, 09 Dec 2026 01:10:32 -0800 (PST)
Received: from 10-86-26-218.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe65774csm7232662c88.3.2026.12.09.01.10.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:10:31 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] KVM: selftests: Fix resource leaks in the SEV and stats tests
Date: Wed,  9 Dec 2026 14:38:56 +0530
Message-ID: <20261209090859.205245-1-gokul02k@gmail.com>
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

Resource leaks found while auditing the selftests.

Patches 1 and 2 are both /dev/sev descriptors. The first is the one that
matters: every SEV VM opens /dev/sev into vm->arch.sev_fd and nothing
ever closes it, because x86 never provided a kvm_arch_vm_release(). arm64
is the only architecture that overrides that hook today. The second is
sev_init2_tests.c opening the device once per KVM_SEV_INIT2 ioctl and
keeping none of them.

Patch 3 is unrelated to SEV: stats_test() in kvm_binary_stats_test.c
returns early when the kernel reports no stats descriptors, without
freeing the id string or closing the stats fd.

Compile-tested and run on an AMD host without SEV, so patches 1 and 2
are compile-tested only - the paths they touch need an SEV-capable
machine. kvm_binary_stats_test passes 4/4 before and after patch 3. Nine
x86 selftests were run with and without patch 1, which touches the
library every x86 test links, and gave identical results:
set_memory_region_test and x86/state_test fail both ways, as this host's
kernel is older than the tree, and x86/kvm_clock_test skips.

Changes in v2:
- 3/3: the early return also leaked the stats fd (sashiko-bot). Jump to
  a label at the end of stats_test() instead of freeing id in place, add
  a second Fixes: for the fd, and retitle the patch to match.
- 1/3: changelog only. Dropped "mirroring arm64", which closes its fd
  without resetting it; say where sev_fd gets its -1; and note that a
  restarted SEV VM does not get /dev/sev back.
- 2/3: unchanged.
- Cover letter: dropped the claim that these are all on paths that run
  normally. Patch 3's is a sanity check.
- Rebased onto the current kvm-x86 next.

v1: https://lore.kernel.org/all/20261201090632.2482795-1-gokul02k@gmail.com/

Gokul K (3):
  KVM: selftests: Close /dev/sev when an SEV VM is released
  KVM: selftests: Close the SEV fd opened for each KVM_SEV_INIT2 ioctl
  KVM: selftests: Clean up in stats_test() when no stats are defined

 tools/testing/selftests/kvm/kvm_binary_stats_test.c | 3 ++-
 tools/testing/selftests/kvm/lib/x86/processor.c     | 6 ++++++
 tools/testing/selftests/kvm/x86/sev_init2_tests.c   | 5 ++++-
 3 files changed, 12 insertions(+), 2 deletions(-)

-- 
2.54.0


