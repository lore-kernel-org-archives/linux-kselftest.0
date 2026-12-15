Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336025;
	b=S3gwCuSwBdWFOCJaZQPDUF7M16+SUFdsWCY4Mm91jripxUc1bOGTRGYMJZCUSHdlHG/h
	 MJtgYYPFgEl8PS6C6pFhdiBsh4zkXjrDBU0wOWQtDbEVVLmJxz4Q4BhxmyypJNFv53qIc
	 1QGZCfr20RPuz59Kt0snCezZqATs96oACJS7oqe3xnZAGFS+Tt1qa4bnRQLi1BmaHlTwN
	 mJNpgPIvoFLyeU5s4UfknoIKG/QGfeWm/GNSsIvVs3qVxXlrDQA4EgOE1niWPuc7XjbEj
	 0YJaKasoKvb9wqATS5z1CGsTSRvYpsZ3PxRj1LvtsGbAqil9Bye/aW4oY+kPCqrITvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=X+u87euJWlSCWM04zFig1VN5FJpRiSIprjyXDB2cw6Y=;
	b=QCHh1f7gQGl/vq3pVaG27fgz0Ck3Ofhpyv6FnmlVr2Wf6lVR9ncXZXlYs/Rj6G14izQW
	 gdsLWejk22DZ/hkfGiTe+m67TOHJ0b1FHtHqiOgsDFQT7BhwJkxflO7W7sskmikWYl31N
	 NBWWmjUURU1jbJOMxzl8IoNLUFYNZdVbktQePu9T3iR+3y/L4/QiL2MyLOZSfIJRgZ/nm
	 kaOuCgYipCPRV7NA6XvUJgo2AlSin1JwEm8f7WOx/vwz8P/fLEh+jeRerKXfVzfEj4OWv
	 GJaeSdkZ6ITVYPbEIq6QrwDmd2yJIqIj3Z8UI/y4FNhAAQdmvamHeShbMgmN393frjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=bV3Q5wY2;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F1A606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 12:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15F1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=bV3Q5wY2
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso5467785e9.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 04:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797336022; x=1797940822; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X+u87euJWlSCWM04zFig1VN5FJpRiSIprjyXDB2cw6Y=;
        b=bV3Q5wY2ocAZtLdsywhtBNC2svfXsHW2K6QEB50+NQrdWVZoLQb6+TTs3c09Wn93af
         +dfBq6tuHyc+xSuLq9MaYHkFsR0af+WGEegXRQAOt5ZgJrB82UjxDcucpgiEa5KG/1fy
         D72cZ6ukWhoQlG1RKQ99bWB/YvWz3YLWlwS7YkiavPgR/9B90w83l7N2U7hl3gNDF8U1
         Ei5Si9ZUjDJAjolkzADaXojna8YOoK0nYNhcC6vZyPRCQMssJnDx8rBVsGgGqZvT0pvF
         /cWBxgoi4wp9NkpT5ebgafsOdcJhWNRu2TkaX8yuJH05m9WQrsJeXFd5cVbNS30CZYlH
         WmmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336022; x=1797940822;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X+u87euJWlSCWM04zFig1VN5FJpRiSIprjyXDB2cw6Y=;
        b=UrFEDH+Zuut0d7coeQ0KnEg0Xe2kRPsbadfQeZGp2MpWfRVysC9oWInCWldyLVmyA2
         v7Kh9cVc733+ftHA/p1rILR8PNx63Rczj1BlrkzHXCc3ZMeMV63mMxLXOiLIE+uf8rCj
         xL7CCzWR8sfbkRPLonOQqA6sVvNfQ7sAI3emUgQBpXRIgvbytvAZ7QKOPBEW/jf9xXRP
         ggFe6HCodCOtWQTQIhQhcKq7dvVuU8/g+lZD9HzaneZYnBQKI9XiYD2/Doc5LmhyR7ae
         KCnHq5FVelzze+NyK9UwaMcLJHStAafJEPFmW11FI2LdKJb9Y2WM+FsijzvxIv273jyK
         npKg==
X-Forwarded-Encrypted: i=1; AL+hErFwKMrmH4IBrxiEV7uJxIZBNfRuE3JLI6ZsVUatKzb0e7k9EyIU6B+GfnoSpdFi5BA4oH0hQ94QbVZgVlTbwbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVi0W8lZvfrj0aT4VSP1ZZFqpFf5218p2aQU8BpjHHn3gyUs3s
	BB4viZ5GSI/nBZpU6ngwtyWS8LiQH0N41B4fUgYWeLyxfmPBMP8GmOpy9CPP9MzUVkA=
X-Gm-Gg: AZFdTZc3u3j35zeun5GuHDfLWBWXtwVlPGegs4EAOrf0N9rYsVAzi1giMNsZJEFmXx6
	8kxhsZ1RxTec39I+t612gURB+tYevBtoB8/DORx6wZD10nDQAmiLoRvVa4lLmbVVzMBuT6DpQ4M
	fEOPWJEgwhJJlL2e1Em6P95Oo4UA3xE85wjL9yxlCr02pHQ+ehgK+c/wvJCp7+IsH1Eu+FEf0dW
	v9FDg1Y8bpLL+kVpJCJoZc6uYneY7mLcz7PdDxOx+faBEZg0uKbwS5epzN6YkalDOYDSLuIQK3P
	MtftAgVhHtpX7O9ay53oePYclQNfbwzTOFAz5UfuFhe/27dZAvWR1duIJA/BQQSNiU5J4jGtXO4
	SxztKEvJMzeo0fjcJsG3mWmn7X0LJSmr9jTLTGhHw3I9ZlWqpOX+yITJAeWXRYkaon3QOUty75P
	aNjH9boBn/L1AFvVbpVeLhpbJySExpZ2bTCGltmHJjnjGM9/8FP6vYIusVJJdSpo2pz/c1ncXM2
	lDInOmmsf33d/sNAIS9fDsrvBQq8FCp6X66WqAMtv8IZHIftw1TOsEYxS/AjfXkyL9AxEdxMQuX
	2WvdkZ4XHhwiwPYbyF2XWwEULFY8lJ7D2t9toLbYlQ==
X-Received: by 2002:a05:600c:c172:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bd8c1cf282mr34537525e9.6.1797336021782;
        Tue, 15 Dec 2026 04:00:21 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaeaasm41227155e9.10.2026.12.15.04.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:00:21 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/2] KVM: arm64: nv: Fix a race in stage-2 TLBIs
Date: Tue, 15 Dec 2026 15:00:13 +0300
Message-Id: <20261215-s2-fill-race_send_v2-v1-0-0f8d4bef3e4d@pereq.eu>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22MywrCMBBFf6XM2oFmJIr+ikjJY2JHSpRMLULpv
 5vo1uW5nHtWUC7CCuduhcKLqDxyBbPrIIwu3xglVgbq6WCot6iESaYJiws8KOc4LIQhkjN7Ph2
 TtVCvz8JJ3t/s5fpjffk7h7m1muGdMvrichjb9LfaHNi2D4bSw06kAAAA
X-Change-ID: 20261205-s2-fill-race_send_v2-cd2a13e97f55
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Pereq found a race in nested virt TLBI.  Fix the race and add a selftest.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (2):
      KVM: arm64: nv: Make a shadow stage-2 fault retry after a stage-2 TLBI
      KVM: arm64: selftests: Race a stage-2 TLBI with a shadow stage-2 fault

 arch/arm64/kvm/mmu.c                               |  38 +-
 tools/testing/selftests/kvm/Makefile.kvm           |   1 +
 .../selftests/kvm/arm64/nv_s2_fill_race_test.c     | 567 +++++++++++++++++++++
 3 files changed, 593 insertions(+), 13 deletions(-)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261205-s2-fill-race_send_v2-cd2a13e97f55

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

