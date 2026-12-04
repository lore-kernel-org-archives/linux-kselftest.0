Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390832;
	b=P8+N5hOkVtGE5WzLRsjpA6IEbMWkZ31oKMRjwHdtpn+TzdX+zg9EiaU3PIdrZFbi5J/r
	 LMWNOVfXaGpCmQO6ypQetdsF54Ib5TV7P8SOCkSZWg+wqO+bEZ7O+LgWJdM1uF/lfiZKg
	 WLo5RtUYncNsH/rOsBKtWH2gcWKXasDfz8wBMXWjyu9dix3z26D01oYg3kqvfm91B1olI
	 X5W2X9ltf7G/RqKovio1qZMXJzl+60ZphldwCY61Eykeq6h6YtHU1NGSR5FSm5shvGk+C
	 M5uYxhu7J04vMW9nNb9EvzsLxK6/r5aaR6FcEx9u9tyFB0NLXQeZcBGSWa35XJUCAWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wkRYR6FugSi+5osnbdRcgC1a6+e0VqHK4bn37yWnX2s=;
	b=a6QXJ7jhMC3qEIrqwA7RImcQtbYw5Yrr/P4XJ68XLT7xuP/G8jqXkEsKDoCItbi+0fG0
	 Dq8FUvSWb379GgbEKjPR1G8pD/dVj1rz4/iE7OohbogaX9cfqwGqarKzTiHiXJrVgM9mf
	 FuFI9Hf5d1Yo6+7P6174Z65iAqj/v0Ir2vWKIfOFFFNT6MH5L+Zx0DuikiOat9CLCuXzI
	 h4Wc/P0YoZCv0xDugDPQ2HkOMx852xuLH9vsQcRqkBRSXdn1OW3hWC9x5TF0FmhKs8SuG
	 I9SNChwGwEAUxjZINufQl3avco+ZLv2C628wt/gdj2HlevQcfBYehwmlfqFpv06FpgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+w9hO1h;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01ECA606A322
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 13:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01ECA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+w9hO1h
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so263297a91.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 05:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390831; x=1796995631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wkRYR6FugSi+5osnbdRcgC1a6+e0VqHK4bn37yWnX2s=;
        b=C+w9hO1hOXr38Pa0DkShGf74euoI85VGyy6NRAW+0jlRwNe5fDGkONE6pv3eE/faOZ
         txdXNA0DExvfb/jNgJRBUWY2AKkOsh8KuQAsAPkioNIjgEBGDiFMk/E8FCCJYxN4Xa1K
         17YybM6iGTl+5vDoJoI6t6tIwYR6MmLn8KSPYZ+7ZMIs+qpiV1z9oOGjL1QWPWMu/0nx
         m/RAy93n5IQt8jNRZb8o5VALgQG8PgX4smLW7gKhwglm9flq0h6OPhXNxa979zP1Qpp0
         L+poMS17fMwSxj9GyeKdK6/Sbe8MoTMRUsg9vQplNKOBW/dgKGM28+s5h2/QrOmPQ424
         fyTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390831; x=1796995631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wkRYR6FugSi+5osnbdRcgC1a6+e0VqHK4bn37yWnX2s=;
        b=gvk5lIYoSxJXtrd2ipYoYU4bX8fqlPkeI/9aMZAkgS0TyIy5N8vc9MBPGCN8D6ReIU
         XY+zRKfB6GuEpbRwGURTSt4sJIpIhGnFJT0bvrMkuSwIwrxeyHZ9KP4oqcHvV3Jb269s
         /nSRZZExjmnUnNhq7487oKGCe88simSFwVyU1Er5KylEZwNhFwMEHalW+3xXyChgLIUQ
         OneAdwBt5s895r/RewxZDGNgf3t/mp/h7HrF7IrrMrvYoGRHMqUhi1q+KbDL6bZ3TRAD
         fwB1OsIJJm0JZ23XV+vBdnLhDy/cXFJxlHLpoVDgkluhrJOZCUMOxIaY/roF+zex3smZ
         3NnQ==
X-Forwarded-Encrypted: i=1; AL+hErEoJwPr2JSZSm0wSAxtR/YJB5LRFfUC9jp6ojaVLNhGwkBivI7hoHOZNMw2dgHdx2xmhJY3OJoDezF1pqdX8yE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ0mr/noxLu1eh9xqti20eApw8BjHdaltKdF+pcpG0cc8EnPod
	+TopX866NgDgIAecIe1xOG+V6aZtoDSL7sNb8YS8SdlYSGvbW3u81paZ
X-Gm-Gg: AZFdTZeuyDc4M/1t32SY0kHhlF+rqe0IKVYbHc9GQ7CquJSXhcshl3UoRrj9jvYLfzw
	RDjRUoevXYElMBufYsUfqABAI73JOOg0qfvdI1EV+YGZJragzkBxHQuScGz5BPbLzTEB+aD1/sJ
	nUz4To0R49BQ3mne3RLrP+BWvRZQy0skesjvR2u2ls1pi8Kb+xr2CDwDRdLN0vPeDKGmVAHZViD
	pk7cnJkXfLPujpFuTYEzJYFDI4if4ljyUs47QtfL8ddbxQqN1G+9jfg8WUGVqcXPJUg8Y/3+RXd
	JYwuHfCL2Q0ZEI6fzePzipFuGNLnHUPiKS6sRgaxDsU7A8zMdOn32h20wDMa7z21muYBweDJ39B
	77kc3+QP4caZwEUWFX9ZAh3i3i1SH/uZ2DOKH0iVKaN+HfWPlX42UxUQgfy7wt+IL3xXC4hR8T8
	xU6siSFfsQ9rCb0MYnhDZE06BxCQJaqYLDhRM9jM9rnD41i5NLCCPmGEGkRF2uIc9u5Yge7eT6v
	v5naSXtUxuSrzUPf4QfkvEAzw9DxOLbVD+1RMi+NDRgWUyOGxBLurYCDti9GKvSfu4Vz2DRtvO6
	9XkSzUghyLP+jpw1imRSEB7mniEwuIw/7A==
X-Received: by 2002:a17:90b:58c5:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b5e05d66ffmr1601313a91.20.1796390831279;
        Fri, 04 Dec 2026 05:27:11 -0800 (PST)
Received: from [127.0.1.1] ([2401:c080:1400:1cd5:5400:7ff:fe1a:9a4c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c407asm1572585b3a.30.2026.12.04.05.26.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:27:10 -0800 (PST)
From: "Bingyu.Xian" <shanbeeyoo@gmail.com>
To: Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>
Cc: Andrew Jones <andrew.jones@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Shuah Khan <shuah@kernel.org>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	"Bingyu . Xian" <shanbeeyoo@gmail.com>,
	kvm-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] RISC-V: KVM: Expose G-stage page table and mapping stats
Date: Fri,  4 Dec 2026 21:26:49 +0800
Message-Id: <20261204132651.413976-1-shanbeeyoo@gmail.com>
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

From: Bingyu Xian <shanbeeyoo@gmail.com>

This series exposes per-VM G-stage page table and leaf mapping page counts
through the KVM binary stats interface on RISC-V, together with a KVM
selftest validating the counters across mapping, write-protection, huge
page splitting, and memslot removal.

While commit a92e6041c5e5 ("RISC-V: KVM: Account G-stage page table
memory") accounts G-stage page table allocations globally and per cgroup
via NR_SECONDARY_PAGETABLE (SecPageTables), userspace VMMs still cannot
inspect per-VM G-stage page table consumption or leaf mapping sizes
through KVM_GET_STATS_FD because kvm_vm_stats_desc[] on RISC-V currently
exposes only KVM_GENERIC_VM_STATS().

Patch 1 adds per-VM instantaneous counters (pgtable_pages, pages_4k,
pages_2m, pages_1g on RV64; pgtable_pages, pages_4k, pages_4m on RV32) to
struct kvm_vm_stat and kvm_vm_stats_desc[]. All updates happen under
write_lock(&kvm->mmu_lock) (or during PGD initialization), skip local
G-stages marked with KVM_GSTAGE_FLAGS_LOCAL, and decrement pgtable_pages
synchronously when page tables are unlinked rather than inside RCU free
callbacks. Matching x86's pages_4k/pages_2m/pages_1g naming also prepares
RISC-V for selftests such as dirty_log_page_splitting_test.

Patch 2 adds tools/testing/selftests/kvm/riscv/gstage_stats_test.c, which
verifies root PGD accounting on empty VMs, 4K pre-faulting, repeated
faulting and dirty-log write-protection without counter drift, 2M THP
mapping and eager page splitting (2M -> 512 x 4K, pgtable_pages +1) when
backed by THP and kvm.eager_page_split is enabled, and memslot removal.

Validation:
- Rebased on riscv_kvm_next (ffdc855900a8).
- RV64 full kernel Image + arch/riscv/kvm/kvm.ko (W=1): 0 errors, 0 warnings.
- RV32 rv32_defconfig + CONFIG_KVM=m (W=1 on vm.o/gstage.o/mmu.o): 0 errors,
  0 warnings.
- QEMU 10.0.2 (rv64,h=true,sstc=true) L1 KVM runtime test:
  * kvm_binary_stats_test 2 2: 2/2 pass
  * riscv/gstage_stats_test: 2/2 pass (4k_mapping_and_unmap and
    2m_thp_and_dirty_log_split), 0 kernel warnings.

Thanks,
Bingyu

Bingyu.Xian (2):
  RISC-V: KVM: Expose G-stage page table and mapping stats
  KVM: selftests: riscv: Add G-stage binary stats test

 arch/riscv/include/asm/kvm_host.h             |   8 +
 arch/riscv/kvm/gstage.c                       |  60 ++++++-
 arch/riscv/kvm/mmu.c                          |   2 +
 arch/riscv/kvm/vm.c                           |  10 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/riscv/gstage_stats_test.c   | 158 ++++++++++++++++++
 6 files changed, 234 insertions(+), 5 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/riscv/gstage_stats_test.c


base-commit: ffdc855900a894034a63a46d699e0326dea3c991
-- 
2.34.1


