Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005805;
	b=hcbxYEjoMPCMTJ8WfPwEP6aM8HMagLFdubEdtDcFba8zkCQtgcGEMPehrFO1FANDYmfr
	 FpolRh8rtNcK0qdt9x9azsbJsD3MTGiMLSpCLSfc07kZeEypiwRtcQnb403xjs5ZS1gXC
	 kWF/34lt0LHgkjLw+TjSxoHlsg/EId2DDlPfgvbCwheCAWW3i2+wk9sKfhyQNlq8yl56M
	 zXDl1lJujkxdx5Lyb7/wsmj+gdYJchSCZIMzk7NlklTjtRaY6ApH+KhUiYHdBIY3U1+mf
	 G7umNFxCCQvYgL8fz4nV7IPxBcIGBi6j3cOuaKWz6e9VPCwv5y83R8ikNAggmTs1itw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V9GrOW7kJV+OAg0VTh2DpPLTpIxB8hzSYc+j+7iTvNM=;
	b=zl+bTYNm5UNV+GXpfdD0vr29c5gfLzYToQ8221viLY0isYjLQgt1bCK6Gj3A+E6wG+Bx
	 3ONUmDae2Nro4M1BTHgmOVoNGxlWjlxF1MJtrIC8E1jKzW1UITpysFl6LAbm+N/MMRjqc
	 R7gRa3Nn6lObe0PMDpS+8fyhEMSUHrhR2tLobuDlwgYCD2VonvzxsP7ciLK45ULOOKdb9
	 tUfc7NdYs66x9KZW9i4JR0RjOvZiTnHlkitIowEjRNHgZF3lwLPXTzpojOZs1//l4aQJp
	 sEPiM+mIHNsLDzaWLiRxzHrclq8SSLZxx7sIcddWegC2z61KX6DKrAafb0Bnl3JjOrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=LEKdZdA+;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E93606A325
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 02:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E93606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=LEKdZdA+
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so4249203a12.0
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 18:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005804; x=1796610604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V9GrOW7kJV+OAg0VTh2DpPLTpIxB8hzSYc+j+7iTvNM=;
        b=LEKdZdA+mpzmUofXuJiufl4EjrYHqJhVpXI5CE6pgwwPyTnbK0fwCZVmpUddLK0c0P
         +E3l/GOGIBQVijCS2rF61gewmSmIVuotTnVIhFt5g4118N8KVdONd9IA57CRENuPDNoG
         LHglE+fBpYk71LtpXaNApRgNo8nFVFeJgBefcAMUKihCoy7eblg0qe1oCqsQgV6Nd+k+
         J8vLFjvKEEn6/SfJE4sddZ0gugvvHnYeV0v/nR5TRXt4CtorssqnuE8CnC+snmICZtJY
         OF1EC7lEEJNsoAuLL1spQ/EdWZO03ZCVU86JSIjRdeHjPdqEVYeGdXHtc70pKM46bVMe
         7BWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005804; x=1796610604;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V9GrOW7kJV+OAg0VTh2DpPLTpIxB8hzSYc+j+7iTvNM=;
        b=nwdeZlOPmsLNDLOxg701/lbKA5NNR65OuyTmNPP6N+OoF9vm21DOdg5IOQRT0WWOO2
         ysBwjkWrAPtnqi9VYCmSSauVQTX2bZa+ZRXmgJAZKM8gSSR3Ct9aeuBYjRT1lTKGskqG
         VEsMLNd6sK9bFP2narKvpauuFA1M0VlqQR+i+u83STfU37n4oHvk6GKm8cdLn8arl+pd
         s6c25xwdCQKxumq6yv13kLTu9dxekbeAh2LaJL9RoxKPOMaSSo/eA8Cgj22Mo/1C718j
         wrtm95VM/PwOM5Kmq7aJcNuLklsxHq9MzpG5Oz7dP3ZYmWwPHmTpLnVYAVF0PGTTqbUi
         B7PA==
X-Forwarded-Encrypted: i=1; AL+hErFGmKa3nmPcz3TKPBSUC4Bq6vXDndL+KU/GrmFFQkqgeHg4o0iyIRUrDNLtahrMRjxHPmlSr049rWR1ZivkdDs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EnBOBgEUB4ba26ZpK70U/K1HzXytX2FrqXRRf/QZIWKgPwfYG
	6P5Fy8tC+Xvt1L8bpl/J9EhsmZh9j79FOSr61dbYm98RdvOExm3ArDUAs64Baorc1W4=
X-Gm-Gg: AZFdTZckmLz1GgsgMpafC+i4QMFhHUDjNN9T0mra4xtqh9zBGvD6lfBbgLXSrUzEYEH
	NIGAEnMQ8dlt4AcK3KufnAzdiYMxC0Doea39aqC02+TFfBw5WaZDkZ44rb8DFo/qrfSCs/VhZUK
	JsM6VACu0CIUgFpGBCu5sRa7PLXY4v2ysBCzybWhjr1a7PODidine58Mh41cS5Lqi2tp8jdtcfL
	E8sc1dBuOACmRYHaizgrXUws4u3EBDsdu8yHtirru7Fm7Xkqu69JH5K1RWGoqY+UoeP/MA9ukyW
	X+pbEPtU1R8R64o7Dc6CtrS5xMVTDISNPfOLA7U/zcGTaFTYeB1QegZYfYsgeZrbg8df9dawYsS
	+nIqZpqeJudwWPPHjmbK6qXLH8ZP60dn9W2EeVtmq5t323ZqJuWWScjWtwSsWfDSQ7NGapOwzyR
	07LsJZwNBkmZhRRtLwh/zx2G3bi8hmwMOFAZaw3WDMPoi8epWg2csowXlfhln945rRRf6p0ch+z
	ONTqF9gkEKwWrSjizE7A+g68sI0sf/NsbGTrFE7FrHt6KHnLWghZDGSeyNgYHz/ifRkO13BhJYt
	Ymc7Hb15Tu55jfyPTuEjths1TbBcz/3FIAsc2zYKV+eDqdsemPKPxP0r5uMaRNtvBpP1
X-Received: by 2002:a17:90b:5289:b0:3b3:8094:321d with SMTP id 98e67ed59e1d1-3b41c9080bamr31681804a91.32.1796005804265;
        Sun, 29 Nov 2026 18:30:04 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.29.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:03 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [RFC PATCH 00/13] resctrl: Introduce a framework for logical control IDs
Date: Mon, 30 Nov 2026 10:29:16 +0800
Message-Id: <20261130022929.71748-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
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

Some resource controllers can accept a wider request-ID namespace than
the number of configuration entries they provide. Arm MPAM PARTID
narrowing is one example: requests carry a PARTID, while an MSC maps it
to a smaller internal PARTID table. A future RISC-V CBQRI backend is
expected to need a similar mapping from request RCIDs to controller-local
entries. Resctrl currently uses one ID both to identify a control group
and to select its hardware entry, so the smallest table limits the number
of groups exposed to user space.

The framework uses a logical control ID in generic resctrl while each
architecture selects a hardware entry according to its own model:

                         generic resctrl
                        logical control ID
                                |
             +------------------+------------------+
             |                  |                  |
            x86             arm64 MPAM       RISC-V CBQRI
        direct index        MSC mapping     mapping (proposed)
             |                  |                  |
       hardware entry     internal PARTID    controller entry

Without controller-local request-ID mapping, the same request ID directly
indexes every controller. If g1 configures only A and g2 only B, g1
cannot select its private entry in A and B's root entry while g2 makes
the opposite selection. Each group therefore consumes an entry in both
controllers. Controller-local mapping makes these selections independent,
so A needs entries only for the root group and g1 while B needs only the
root group and g2.

This series gives control groups logical IDs. A new group initially
selects the root policy and consumes no private entry on a narrowing
controller. Its first explicit policy write allocates and programs an
entry only on the affected controllers, then publishes the
request-to-internal ID mapping. Controllers that have not been configured
continue to follow the root policy. A same-value write still creates a
private policy, so a later root update does not change it.

Entry reservation is completed before a multi-controller policy update
and mapping changes are published only after the entries are programmed.
Group removal maps requests back to the root entry before an internal
entry or logical ID can be reused. CDP keeps separate data and code root
entries so the default policies remain distinct.

Identity-mapped architectures retain their current behavior, and I/O
allocation continues to address a hardware entry directly. The generic
framework supports both direct-index and mapped controllers. The RISC-V
backend itself is outside this series.

Base: next-20261127

Yunhui Cui (13):
  resctrl: Introduce interfaces for logical control IDs
  resctrl: Add prepare, commit and abort hooks for control updates
  resctrl: Add a release hook before logical control ID reuse
  arm_mpam: Record PARTID narrowing capacity per MSC
  arm_mpam: Select PARTID narrowing per component
  arm_mpam: Add an internal PARTID allocator
  arm_mpam: Add request-to-internal PARTID mapping
  arm_mpam: Apply PARTID narrowing to resctrl control groups
  arm_mpam: Separate request and internal PARTID limits
  arm_mpam: Map CDP data and code defaults separately
  arm_mpam: Add kunit tests for PARTID narrowing
  selftests/resctrl: Add a test for control ID allocation and reuse
  docs/resctrl: Document logical control IDs and hardware entries

 Documentation/filesystems/resctrl.rst         |  88 ++
 arch/x86/kernel/cpu/resctrl/ctrlmondata.c     |  38 +-
 drivers/resctrl/mpam_devices.c                | 857 +++++++++++++++++-
 drivers/resctrl/mpam_internal.h               |  25 +-
 drivers/resctrl/mpam_resctrl.c                | 288 +++++-
 drivers/resctrl/test_mpam_devices.c           | 619 ++++++++++++-
 drivers/resctrl/test_mpam_resctrl.c           | 172 ++++
 fs/resctrl/ctrlmondata.c                      |  28 +-
 fs/resctrl/rdtgroup.c                         |  18 +-
 include/linux/resctrl.h                       |  17 +-
 .../testing/selftests/resctrl/ctrl_id_test.c  | 380 ++++++++
 tools/testing/selftests/resctrl/resctrl.h     |   1 +
 .../testing/selftests/resctrl/resctrl_tests.c |   1 +
 13 files changed, 2470 insertions(+), 62 deletions(-)
 create mode 100644 tools/testing/selftests/resctrl/ctrl_id_test.c

-- 
2.39.2 (Apple Git-143)

