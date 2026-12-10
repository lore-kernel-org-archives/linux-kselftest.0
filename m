Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906073;
	b=tKXFjSzStZP2Njv92wM13ek8csXPMIDETUL5AVIRanaEO5byqAeIh/df71zqFSw8hglk
	 iOyFQEyPJIPXx/iSasWNvP9jdOr4VBi1jUI14ECSZ94RErHP+byVKkdDyNhIhLMDuT61t
	 9Kw7VmoTD1AcEVc7bEro6hK4tPKhoMlnruTN88GdJP95UATRV1r6nLrFOgp7p9WTou9LQ
	 CVVbvZwIjl0iEZVl2vSWFjv6w21oYS/6oV3hz7hd+cUecIu/2VXe9FS9RLG6XYer60VxB
	 wv+bhG6FWKuJJ/TcjFTOtOAQaGlj/LIPKh4GS3ZUXkjCsIeD7fMzCRgpf0DhBu55eEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SCruSbSLOeDqwpnxGnWFb+L7E/+hfqa7H7BwwLD1vEY=;
	b=49bvh+jnaGsEdHQ2azHp61ps8cv7Q7wAFvy394iOLEoRGluC1sexGUiTistkMcVLYp5G
	 EdTen4kSji5vp+kZ1zZqWLS13wp3qRHUC88H9XHrnMxtFUAFoXGP+EpnxM7tLZtRAyEcS
	 aXLhgvVJtsU0WsLK0Aq5Zvrin9dY0w3NMqdpIqDLwbU6FRZNQpAce/D75e456VAxacLoe
	 au4nTNZ5GV3W49qdGECho32qwcFlKPYqQ3FFv2uDm/FTu0VwdzPauKAIFfnJvMp5Pl6d1
	 MbkVlOt0jckJ8TTHyIq/pxR4Tt6vLkDpSPffiXDsZ1tOKYZjk0TCn8+1jnu9YImX5Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PzC8r9zw;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32CA606A325
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 12:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B32CA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PzC8r9zw
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0634667aaso4761115ad.0
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 04:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906072; x=1797510872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCruSbSLOeDqwpnxGnWFb+L7E/+hfqa7H7BwwLD1vEY=;
        b=PzC8r9zwZOnELl6gWhjqZ5HEds1qzlMVwbkYvbcn92dd+f2IXM0meqCJCTz4a/ZwHv
         z20bycEmipAFfGDKBek/C3r1TxFNXUZ9cwA4FuNtCweeufbELZizV5JUl42/891r6+aj
         pmoJkO/m78LO6FhoCcbeWMf+wwScTYpgW65Jh3eetgoB0+qoT5JQxYFGemrixAx5DL2I
         t5tC0b/Z105VUwylouOsJNuNOhqSeAB8SYvx4TARi8I93d/J9BAQsn0xwbaGNWes1Gaf
         2Ry0pErL4q4wtUHDIX/VXabDFjbEwjt6uuaLBEzKE/13Orjia8RFO3M7U/Pfyz/VhjxR
         E3Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906072; x=1797510872;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCruSbSLOeDqwpnxGnWFb+L7E/+hfqa7H7BwwLD1vEY=;
        b=R3c5Sv7KV0eMoTK7YIku6vbMQ1OVbAfVbBGrGkSZMY1y4t9Lc06R0pJjy0vIJ8UR2i
         rnKL0wTWGq1FXposCsGnwxp9EHGogAaWfDoRvo/A85t7uY9pmXG1OVrWgsSzvM0N8Ldw
         l5f/cVk6pvOv+opPJPWCjt3JxR92/jQf9DLQa/bXBwFePpiS9mj+/lplivXHmhs/xsi7
         XG4eftdlBJT480UTR1RkbAQf19UJJaDPxkCLO1VJAM6j1ChnNTA+WT6tIWUpTxEhGwqQ
         fyHzEexQ0UvYOjR1gpUQd5F2vqRfsr5Q8WVx+4XI0dQYt/bDR6EMQ67qXJvg6GZQ+JYu
         dVRQ==
X-Forwarded-Encrypted: i=1; AL+hErHBn06+fG1k2WOdrLdv0Hx2oorM5+mZLjvxkX+TI8qIl8WzSzAsbuYQAMEK1YBCPIyJHUqRKpn4tG+Rc7jVMmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uERMiIT2ctiF9RO8KKcco+mMJl+LDuOG/nZjo8wf3Na3ohe/aKr
	sWxlwe/gcMgmuFK/LoB46UREYsWy0XLPdmXatNvViqgoqUwawDGlY23l
X-Gm-Gg: AZFdTZfTKJyjQ/E2UFdBqCIj14Q9VpS5wFwRlzXEAM1WR61CIQqHH8h/jK05fk2ePk/
	Ql51D3fG1C8Sv6Izzqeo86iDWRzV3+zoFGip+X2cEpfCtWPIkKx72F3UeZ2e9ubYMf3X3OWM2N/
	pIXkuYIrfGIX2I+pAzECLKP3Lkahg4BkHxKYtxd7cX4yQ+uo5cWFvj9rR1S1mU8p0DQlMNDnawU
	y1Nty+1O9SOwzFYEpA5/28Wb2lQEYvjNbpiYfSkgtmCudOMCHppq/GCh0idP6Mtkn4txCGtvCVM
	UOChtNEES9hIDgbOw5JtIJ/Nxij/M6kMqGX+AAZVX0bUiJ08CbS/IEBxb5eH8Go95++XVmrbRB6
	hBIszImuwHOQ+8RKd4iIP13Or6QWy7OEAefpJYJaw+S3KXbCivoE+1PiWOj77N4y2trO/K0b0Db
	ERxSiuIOYuSEDzf8ybJx10OWTbcTyKx4gC0JXpd0HPUKvJIivhdN23I8QAivG0fkkXnz9LWeyfa
	oVujVDx2q4Ve9tgUwFKXN610FS9tZn1MjhdBTO7fy/l2L2HR6VA1gmzHBf1Sp3wqQf+wEwFDh5w
	N21oE7U90TjW0Lell9lNu/vRZM/SVQ8fyNnPJYqzjuFacNmjxw==
X-Received: by 2002:a17:902:d984:b0:2f3:fcc0:24e2 with SMTP id d9443c01a7336-2f45738fd7fmr20254735ad.9.1796906071135;
        Thu, 10 Dec 2026 04:34:31 -0800 (PST)
Received: from server227.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b585bsm39257835ad.22.2026.12.10.04.34.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:30 -0800 (PST)
From: Zxyan Zhu <zxyan0222@gmail.com>
To: Richard Cochran <richardcochran@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <rmk+kernel@armlinux.org.uk>,
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	Zxyan Zhu <zxyan0222@gmail.com>
Subject: [RFC net-next 0/3] ptp: zero-syscall PHC time read via shared-memory mmap
Date: Thu, 10 Dec 2026 20:34:18 +0800
Message-Id: <20261210123421.2340826-1-zxyan0222@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Reading a physical PTP hardware clock (PHC) today needs a system call:
the PTP_SYS_OFFSET_PRECISE ioctl.  For code that timestamps every
packet, that syscall dominates the cost; on an arm64 board we measure
~576 ns per read, ~1.68M reads/s.

This series adds a generic PTP-core facility that publishes the PHC
time on a read-only shared page.  A process maps /dev/ptp_mmapN once
and reads the time with no system call, interpolating the last
kernel-refreshed counter/time pair via the system counter (cntvct_el0
on arm64, TSC on x86) under the same seqlock scheme the in-kernel
vmclock device already uses for virtual clocks.  Measured ~21 ns per
read, ~47.5M reads/s, i.e. ~27x lower latency.

The kernel keeps the page fresh with an hrtimer (default 10 ms,
tunable via the ptp_mmap_period_ms module parameter).  The trade-off is
a small interpolation error bounded by the refresh period and the drift
between the CPU counter and the PHC.  A driver opts in by setting
ptp_clock_info.has_mmap and providing a cross-timestamp callback
(getcrosststamp); the PTP core only exposes the page when the system
counter can back it.

Layout:

 1. PTP core facility: a new UAPI struct phc_mmap_abi, a per-PHC
    miscdevice and the refresh timer in drivers/ptp/ptp_mmap.c.  It
    needs the cycle-to-ns factors of the monotonic clocksource, so this
    patch also adds mult/shift to struct system_time_snapshot (a core
    timekeeping change, Cc tglx/jstultz).

 2. A generic cross-timestamp fallback for stmmac, so a PHC can drive
    the shared page on any architecture (stmmac currently only has an
    x86 ART cross-timestamp).

 3. Documentation and a kselftest.

Measurements (arm64, dwxgmac2):

  method                latency     throughput
  ioctl syscall          576 ns      1.68M reads/s
  shared page (this)      21 ns     47.5M reads/s

The 10 ms hrtimer refresh costs ~960 ns/tick, ~0.01% of one core.
Break-even: beyond ~173 reads/s the saved syscall time already exceeds
the timer's CPU share.

Open questions:

- Should the page be a separate /dev/ptp_mmapN, or an mmap() on the
  existing /dev/ptpN?
- Is a new phc_mmap_abi acceptable, or should we reuse vmclock_abi?
- Is the fixed 10 ms default refresh period sensible, or should it be
  derived from the PHC/counter drift?
- Is adding mult/shift to struct system_time_snapshot the right way to
  expose the counter frequency, or is there an existing helper?

This series was drafted with the assistance of Claude Code. I reviewed
all generated code and performed the hardware measurements.

Zxyan Zhu (3):
  ptp: add shared-memory mmap for physical PHC
  net: stmmac: add a generic cross-timestamp fallback for PHC mmap
  ptp: document PHC mmap and add a selftest

 Documentation/driver-api/ptp.rst              |  21 ++
 .../net/ethernet/stmicro/stmmac/stmmac_ptp.c  |  74 +++-
 drivers/ptp/Makefile                          |   2 +-
 drivers/ptp/ptp_clock.c                       |   9 +
 drivers/ptp/ptp_mmap.c                        | 317 ++++++++++++++++++
 drivers/ptp/ptp_mmap.h                        |  18 +
 drivers/ptp/ptp_private.h                     |   3 +
 include/linux/ptp_clock_kernel.h              |   5 +
 include/linux/stmmac.h                        |   1 +
 include/linux/timekeeping.h                   |  17 +
 include/uapi/linux/phc_mmap.h                 |  32 ++
 kernel/time/timekeeping.c                     |   2 +
 tools/testing/selftests/ptp/Makefile          |   2 +-
 tools/testing/selftests/ptp/phc_mmap_test.c   | 148 ++++++++
 14 files changed, 646 insertions(+), 5 deletions(-)
 create mode 100644 drivers/ptp/ptp_mmap.c
 create mode 100644 drivers/ptp/ptp_mmap.h
 create mode 100644 include/uapi/linux/phc_mmap.h
 create mode 100644 tools/testing/selftests/ptp/phc_mmap_test.c

-- 
2.34.1

