Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431151;
	b=gKjZO/THLq22C7/jssHoMxdXBk+fC4JnEgrGONl1BhpRdGqkJ92CcfC8v22P8VqYsRpn
	 7SRSbCWrx1MTnc/ssLVFkle9gcTW2ntmV7oIIJvdh99S+7soCkWLNShukWFMhuFKqGF22
	 924Dcg5VEcP+p1oyKg7B0znSLFW685tr35Y0YglMBOxLug4nqzNUo0d5NEsROlX1m0UZv
	 KsJu/m3/IpvBSRnqx2XfebPtg7oKeUC8AxMcy8JOai1dCr+cF9hM59ko+uQYociE3AZE8
	 1Pv44iHukTf4HWKJ8/B8CiW1aqdBFFJybfENzyUnj94T/YqZsg22xZ8lE6ZoJ2b7Sag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=N/unNSISdyDIyooNd37G+7ugv5llakMG2Iq3tOCY+8s=;
	b=i740xYxnuowlIlNg8dmYuSRtsAXexUViwzeb+R6yKtmgtdNC/uJlzClDsxAgKTKPWjxA
	 y1TOy6RJhkMcArrW31tVxhu66ROtl5Jb2Tmp5/hzOBCkWHla8ymoTRgaPT0nb5cFUKb7h
	 FQvD+TyaydDdm3M4I4aRoryO2wD9eJPz9GIKUjkxbv/nsqUqZvhR59h3a0+sRGs1HDeoC
	 9aGMSuSmOsuy5q2fiviHREwT3Rl9R1A5B6Dda8G0cTC6dUBqqnJLgdgG8njE74tlWR5bE
	 nTyN08QKpRNy44sxYuU+YLaet/ssWhikmi7O83AOc9MjQsDrTu7HvdknKUunMIpYU2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l7Cbpw01;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE16606A32C
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 00:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE16606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l7Cbpw01
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04580de55so11559625ad.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 16:39:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431149; x=1797035949; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/unNSISdyDIyooNd37G+7ugv5llakMG2Iq3tOCY+8s=;
        b=l7Cbpw01YgIANcA6oOWY/EZ9uTEPwY2tWzRg4fxMP2AP4x9Bs+TvaBgG8J37+dDuI2
         r04IQVdOrABM4ZrkxedfBmiXfATPdaUah0mB9xtMTb3Ld772cWi4Km5s4f9zliw2V/53
         QPmwoL/9Xos+Sdi863oMLlUNLSRRWS6OHkwr5M68hpk1k7/Qkx+XeRGJm0N+EGTpAi6/
         5JK4aNFQJXrISOOqdyGy6eLiDyKu/6LZQZNGwfTaW4xe8N/uLyNsPLi9arKNMMl+PCin
         8uDpv0/lIAOSoEHyjR5aglKDfY06scOpF3d0m5EusbfnHY6BHQ5IrA7OxD60ms7UiZL1
         sndQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431149; x=1797035949;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N/unNSISdyDIyooNd37G+7ugv5llakMG2Iq3tOCY+8s=;
        b=EfDp4cqZs8Eh7z/tby0uHQsOQpfCjMj5w3Z+9nIHieKJIWVd+MZIHjjN8jwOGglpgY
         HFX391qa+OtJK0DszIxcE3qTrzRI1MxZDNbeuhO/WsBwJk2ENfXBtavRDjXj07X7zFzA
         Mjy8fvr7Lqht7cGJ4HcICtR714H3DPlpIYJk8yZ4kIR5s1LKoFD4AAoSiZYQQAkJsAJZ
         ogEfG5kqJ2RQJo6pdU1VhE1x/LTRGGhYcBOGkmmQURwt6Afi/6dNHdObt7rcwuJPKV6M
         qg9WJygaCNAAATKxDmgzOhshLcKZ2clv2PW+4Ge9qh9KrGvwrqu2XPaXFr8Ppjrx+EvR
         0NIQ==
X-Forwarded-Encrypted: i=1; AL+hErE/X5Y/2CBPuRjVtKe4WBm2a1G0nz/JJRvlKMnNIje+2ukU7HLwCbPr2Yjp3qpFDp+a9FnNpxn7QGqyGO6bvA0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9N/DRi2oBn+ZBhKv1e9I4j3KUHJOtaW+F/Yn4Bm1NVk6szrPp
	USV/aN0AY9qxuN7PT/A7OkupG26LqNN+rEegOtrRuuu4xbGb+DVAKymnr6hC8elKyjg7Tir/c8p
	qyrWrag==
X-Received: from pleq13.prod.google.com ([2002:a17:902:f34d:b0:2e5:cb32:7849])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:fab:b0:2e9:5714:608b
 with SMTP id d9443c01a7336-2f1ba1a32cemr35777465ad.34.1796431149157; Fri, 04
 Dec 2026 16:39:09 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:35 +0000
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAJNcE2sC/x2MzQpAUBQGX0Vn7RRuhK3yALay8PPhlNA9Nyl5d
 zebqVnMPKSwAqUyeMjiEpVj9xKHAY1rvy9gmbxTEiVZ7MFuulmxzQ7qlEU4gimy3KRmKEA+Oy1 muf9lS01dUfe+H8aFWF9nAAAA
X-Change-Id: 20261202-tdx-selftests-ii-0e3968353b9e
X-Developer-Key: i=wyihan@google.com; a=ed25519; pk=cRi0fKzS5BMxlHyHY2pJv3w/1zcgfYKr6EYGYppdMYc=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=1965;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=n6RLK9OyKwaA7XbtV5ARz8qY4QrLhCECl0keocQ5i4g=; b=V8ndifOJaMsLW5Wisrt9r1onZP97xKfyyNBtint+P07Y47E6gabNTkfoHXg7w13QUgC1QCFJF
 npMnrKztW7bDoHiLV4CJ1wb2OLwGh/jCGde1Oevu28ga7yzN8KBW9Ht
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-0-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 0/9] TDX KVM selftests phase II
From: Lisa Wang <wyihan@google.com>
To: Ackerley Tng <ackerleytng@google.com>, Binbin Wu <binbin.wu@linux.intel.com>, 
	Chao Gao <chao.gao@intel.com>, Chenyi Qiang <chenyi.qiang@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Erdem Aktas <erdemaktas@google.com>, 
	Ira Weiny <iweiny@kernel.org>, Isaku Yamahata <isaku.yamahata@intel.com>, 
	Kiryl Shutsemau <kas@kernel.org>, linux-kselftest@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
	"Pratik R. Sampat" <pratikrajesh.sampat@amd.com>, Reinette Chatre <reinette.chatre@intel.com>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Roger Wang <runanwang@google.com>, 
	Ryan Afranji <afranji@google.com>, Sagi Shahar <sagis@google.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, Xiaoyao Li <xiaoyao.li@intel.com>, 
	Andrew Jones <andrew.jones@linux.dev>
Cc: Jeremiah McReynolds <jmcrey@google.com>, kvm@vger.kernel.org, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, x86@kernel.org, Lisa Wang <wyihan@google.com>
Content-Type: text/plain; charset="utf-8"

Building on the TDX selftests infrastructure merged in kvm-x86/next,
this series adds basic functional tests to tdx_vm_test covering:
- PIO reads and writes
- MSR reads and writes
- MMIO reads and writes
- CPUID leaf 0x1 verification

Since this is an RFC, feedback on the __tdvmcall() output handling
would be appreciated:

To support TDVMCALLs that return a single output in R11 (IO, MSR, and
MMIO reads), we add an optional `u64 *out_r11` parameter to
__tdvmcall() instead of converting all register arguments to pointers
(or passing a register struct). This keeps __tdvmcall() and its
callers concise and easy to read.

Series organization:
- Patches 1 - 4: Add IO write/read tests
- Patches 5 - 6: Add MSR write/read tests
- Patches 7 - 8: Add MMIO write/read tests
- Patch 9: Add TDX CPUID leaf 0x1 test

Signed-off-by: Lisa Wang <wyihan@google.com>
---
Lisa Wang (3):
      KVM: selftests: TDX: Add TDX_TEST() macro to tdx_vm_test
      KVM: selftests: TDX: Support single output in __tdvmcall()
      KVM: selftests: TDX: Add TDX MMIO writes test

Sagi Shahar (6):
      KVM: selftests: TDX: Add TDX IO writes test
      KVM: selftests: TDX: Add TDX IO reads test
      KVM: selftests: TDX: Add TDX MSR writes test
      KVM: selftests: TDX: Add TDX MSR reads test
      KVM: selftests: TDX: Add TDX MMIO reads test
      KVM: selftests: TDX: Add TDX CPUID leaf 0x1 test

 .../testing/selftests/kvm/include/x86/processor.h  |   2 +
 tools/testing/selftests/kvm/include/x86/tdx/tdx.h  |  49 +++-
 tools/testing/selftests/kvm/lib/x86/tdx/tdx.S      |  13 +-
 tools/testing/selftests/kvm/lib/x86/ucall.c        |   2 +-
 tools/testing/selftests/kvm/x86/tdx_vm_test.c      | 286 ++++++++++++++++++++-
 5 files changed, 342 insertions(+), 10 deletions(-)
---
base-commit: cbe54fc3462b3949ab27b9ae81fb9ddb509040c7
change-id: 20261202-tdx-selftests-ii-0e3968353b9e

Best regards,
-- 
Lisa Wang <wyihan@google.com>

