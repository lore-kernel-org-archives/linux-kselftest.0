Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592889;
	b=jB6BvjheACqp0m+Ib1RWsR/E9hoXxSeTFppvsttHomlyCB7nH0o8Ot93W/xnhXLdg/s+
	 VgE3GDd21oEElYvdazyPTODquwkrTj/6U+vRVFNhgpu4j7li0S2aUqRDhJiCgSOVfFwH+
	 Svep7Jy3moWbXDBuUSrpFEi/2ar2DeAogeZ0p1TeU0OpLfbzvJAAE+XC2w3iwdQBceVOe
	 meMKZqfsCEyFgCpvcaXjLUfPKUoJo54vUjeLxh0Y52TY4UPVkCdz0JajoyLB/a3l2lCic
	 EQtkHEqlEOAQ2fFVMQpdu2WAbgyg5X+ZVG0oI8pFTbnpWCI0YMou015pQwyZkyf5iRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=12VR1bDQV1hb4rm3GvX3wtqe4vvhiwA901o5RDWi6x8=;
	b=eGm3KJgdSp1sC4qb+PyobhRl64zASkTgFlZyb6kR6Jvp/PPHPBkRstV2fPVtbFUsiBFB
	 8qen6+Y+QXRuN6JDGb9ZcdZuOXHaGUe1nh7y44++Kmr4cS1M4w30FZgk207AsSEnr92iu
	 iOTfjUlq+pYS9kSX22FFtXHg9d0MVLA/vZFt7m2iWTNnmOMbjswrkkj/L8uAo220Ojqrc
	 T9HfebfBjjSZXbJKKkwzMS4sKLZ9aCHPZHbPxWCTrhcO3UrI6ocCSIKvx6inQ2/5KxRZy
	 7FDHhQpOxA8HiwbzJmC3TREhOOFzttqXiMgxhZpeGTPLQwl10EHXfVExnke2qSKFrVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GUwtPm1o;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B43A606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 11:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B43A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GUwtPm1o
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1481807f8f.2
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 03:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592887; x=1798197687; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=12VR1bDQV1hb4rm3GvX3wtqe4vvhiwA901o5RDWi6x8=;
        b=GUwtPm1oo2wRFXFGg1PuuVPdsz/rvgTHJswxXeUz2xA0XSUG1WQYzxayQpRoWFRa9T
         pkm2JqVzh+KDkF5TtPIH0NysCsZMk/xgep2W3qDSfKRV9yT2FC6Musj+Bg820o7L+QOY
         uxHXxu0oOZMV3I3pS1ku7AHex155LJ3oe7hhXBDcjFROJ1hAHuH9OlWRsAAU7J2iSB/Y
         GA2NWI+4lot0fQQfL3aEhJHxKpG5JQUQg9iLyS2J5BsAf9TjduBPOU6jdyYphGPQMokc
         ifADNiqjb4NLDSpC+ChpDQbh1B9CS1rbY61+DRk1hP+CaMYDcjwJRq4KwqkPMTjejnRz
         Lweg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592887; x=1798197687;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=12VR1bDQV1hb4rm3GvX3wtqe4vvhiwA901o5RDWi6x8=;
        b=2kWU5sATiNgvkezQoYZ2vUuRV1r9M1eqIag+A44eiIVS705pPt4AdksRdwP2sG/ar3
         +JyRZ2yl913OeSZ9VRlTIOXPpyQdCsa6lUDAkQYoS2HDnlqvhffbC2r4fX8FnOe3ck6Z
         HdhMTo5pb97NFizW1w/9u3Tleq4iou8EQGT915LbPk2obcHiMi9XM4ROwQzDcr+pX6X2
         zE1YAbK6Pi/OPlusrGR2dNepVP5pwcRVgo6KEIGJmwH9I+j83FE3PyyiJ5yJ1RjVIiIy
         i1lNjbzBtJVbui3uWCxygh1o+s9lErXgeakPQ05mikGyfqo58qzS8zzkvqq2ngBaaCdl
         earg==
X-Forwarded-Encrypted: i=1; AL+hErEOp4c+OEZidMexlJBPT3BvYY8idorWkUfk7r0MyR6kbmrXi5oUBOSrrio6BDWxu6kEOxAPmMFO1Ssc/3+UFzY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDW9ZiL6HQNIcdXN4hVZsSr1jyas90+9tWOy+AkhIQMLfXjDxb
	b1uALGwKoEBTVAeBXovtYoISZT+21eOxMUpmB2oivtNaiX+afgJGVVvF3NOEj7lEBtRV9aUT65Z
	lyZ8+Yi8=
X-Gm-Gg: AZFdTZeRGVGfJGuwMSVA2RaehzqZiv4BPBfuaMWzhrD3GWcMitOrOuN7I3EOk9kFlP0
	NekzAVcHcAV0rUCQF/Qvwe3I7/ZQOjXSGWcWub6sU6t54X8anZU6Y5PLiTj3N6NGGEsxJlCWatE
	llykSUCdzPzv4bfdVCvK5OzpxZ/Mpa5N5z/iZ8rDAhDpn2xyJlqPcOdoIbVMX/fe08lpiOas86e
	9yXw1WaM0qAY7sKUtOyjdDBL7jZLt+HwA8nMutyIUirWEGhKG2VL9eOpnXQ1XaNYkSReKO4qOlm
	nzDcA+6u5r1QHEz6igVS3H6dVa+vwIsbQQ7HRrlCumFyKpitVhuLrlmdJBHAaxROpb8RpXalgRY
	Jv6Ajj6F9wP/+3maPPY/BcY2aRA8JKzVp2doC1CPeQ8etJK4AKNT1vY3ZMZ6nUKp3L4OadUZGws
	ZZ/h05euLQvFzXmtlhhs7YQykobVnkxKSdLVxavsb9KSIBF12VnrAh/HwclKYUbG5dogMq0ipB5
	VCqTQW/b/rFHissVRu/fwYvd4oTuCq7RMG0gLl3y+EtgAbqc6gHGa6WbwUMgLg75ov0ZumqsNXb
	LDLOgXZwzDpkVKqC7aOi3jtBGyrgEpmlX5d9IpNopZ7Jyfpk0OspyWYbiFRrgXE=
X-Received: by 2002:adf:e010:0:20b0:4e3:326d:105f with SMTP id ffacd0b85a97d-4ec1e51c046mr6873254f8f.24.1797592886606;
        Fri, 18 Dec 2026 03:21:26 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm19054371f8f.32.2026.12.18.03.21.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:26 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/5] KVM: arm64: vgic: Fix some minor vgic initialization
 bugs
Date: Fri, 18 Dec 2026 14:21:02 +0300
Message-Id: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02MPQrDMAxGrxI0V2AZE0qvUjpYjpqogxusJBRC7
 l47XTq+7+ftYFJUDG7dDkU2NX3nCnTpIE0xj4I6VAbvfE+erriNmtBkWWcM5KjnwNEFgnqYizz
 1c8rujx/byi9JSzO0BUcT5BJzmlr052oNHMcX94TZjZAAAAA=
X-Change-ID: 20261218-vgic-setup-41016b4ba041
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
 Sascha Bischoff <Sascha.Bischoff@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

These are minor bugs that affect vgic initialization.  They come
from our formal analysis at Pereq.  I don't think any of them have any
effect on real life, but they're hopefully easy to review.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (5):
      KVM: arm64: vgic-its: Reset ->vgic_its_base on error path
      KVM: arm64: vgic: Don't lower max_vcpus when kvm_vgic_create() fails
      KVM: arm64: vgic-v3: Reject REDIST_REGION after a legacy REDIST address
      KVM: arm64: selftests: Update the mixed REDIST_REGION and REDIST test
      KVM: arm64: vgic-v5: Read the VM id after the init check when saving ISTs

 arch/arm64/kvm/vgic/vgic-init.c               | 13 ++++++++-----
 arch/arm64/kvm/vgic/vgic-its.c                |  2 ++
 arch/arm64/kvm/vgic/vgic-mmio-v3.c            |  2 +-
 arch/arm64/kvm/vgic/vgic-v5.c                 |  4 +++-
 tools/testing/selftests/kvm/arm64/vgic_init.c |  6 ++++++
 5 files changed, 20 insertions(+), 7 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261218-vgic-setup-41016b4ba041

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

