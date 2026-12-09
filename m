Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807466;
	b=oUEVSOS4xWfvl90KlZoy0xbLLxBZ2/PZyN/PTagQ1EMUru6fsi+Ofj6vWi+Ah98HMpTw
	 TIWOXw8kaXDpFjovJYCy7sR9vMx67HirxtskVOZ8wLUAW8Vv7TrS/iXn93iH9AIK7mfx9
	 5YJhMigMyV93evR6/nt6WqEGtIYX6vIyct0LqMvmksOJhDjqeZXH7tjNTIFUrFwr7n8QF
	 /2lBZMDqPgKP2KwvS8SCArVsOXySNmEgjrnDi3as5AuZD5u/45RXKlcxLRQX/ZOMW6aGC
	 xQejnjKZTcfV5FDrB8dY00GELFchNOTCQTGlnMqIWyvVCAwheHEWJ8nS/0YNRlTWCdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yYIjyygIY/QwpAXQkMexRPNEZ+UwuDW/92GJAz+Vno0=;
	b=scOtBSgCuPaSCro06AJk+mZLmnNCJn8ZiQcGpQBFytbv32jy0JPEF0WVSSIVYLLUBCZC
	 yEzMA7fXffZANbmOrO3VIn4t09FN34nrzhlyqHvl1OP9x+iLzZg1XAOXKt+7RWeTnxP80
	 eKTs3tIhwVd1GvjijvTQOyZ3UGKnxuWfNbv7spVCOkJv0yjv9NmLH5ttlab1/ablFwCIQ
	 iWTJJRkpA+13RuuIIl6s7wm3cP1ciHXNk5rv7Iur9n+IpxXSsfLtVx/TY91TFPtvMafUM
	 hyUHeDyUYKaU45pYPGVRh2N7ufDSSSlkBj/MfOE/cf1F8uq6HRoXkM0x46KhjSB76/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yzoBM1Sm;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995FF606A330
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 09:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 995FF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yzoBM1Sm
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso1328254eec.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 01:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807465; x=1797412265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yYIjyygIY/QwpAXQkMexRPNEZ+UwuDW/92GJAz+Vno0=;
        b=yzoBM1SmT33HzYKhlPIFIzjusBtWYQPa5WY/UQJ2rXkFWn02SSEKgXDJ7O5euOleKz
         HTAJHKYNYsq7HVdWB+wYuChQ3WOMGBkH276XCngxAGE2z8C9Zg1aYDOhgAi85RIypdSQ
         GUH4NkB+3gVG3NQRypzzg88Alk62fOWhLJVJdCI+FarArpZRz4+Msnurhp51f/hME3ue
         DXTDF+wGY9QmihEme+JbZpi+nBYCpXELRBkJUTVhRVe+HxHeMw0+2kjIVZTxKLZ8L4XA
         WHJPbaFM6a5/4hPJxNfprXZRGZQmXfkqIVzxdc+LT/3p8EH7GEtq8kS+/mBHxkePuCmh
         Ps5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807465; x=1797412265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yYIjyygIY/QwpAXQkMexRPNEZ+UwuDW/92GJAz+Vno0=;
        b=1pOdR2Zry9SuD5YrKZH0Pt2jbPmRcAJAzglONK+q8aepU/gOnghzLY/74fWXm3ZDfm
         XbiWuJkrjqyKdObZ1WGzSD4FkkFw8lMuHUDU6KpYviqTZdqzGqGD9G/CL0opyo5vt5zu
         kMZwiN7Kmpu1nVn7M21FxXeJzHVSCcQTjwi6rCwXHgP1aojBnKq0JvW8Bv6rXy6BF9++
         vKFoF9dgUS2w6RXYyA5h2/UL4Rq9iYvzGEqgcpytd3oPN8doJcwCZwVQJoW+JiziC11R
         yfAybxdq0DonQGD8LeUX8KntA1L6LqSZ7Wyk6qheiefAd68ZhCNw6WjvgL1JzrqHDQ5j
         /p1g==
X-Forwarded-Encrypted: i=1; AL+hErGjio8rKoKReNwFfCGJOsLG06MEIeFh/F3O2Sma//mpwnGgCGng26MKKEjIRCdisD4S/p0hN80czr1D7nXSZZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOqkDJo6vtYSwR6FJccsjRhLcazO8Q0Ro3J/TpSnBv4uLBRP/j
	8HPgLnORnODksyDWKhcf+QYexmaUZFc58S6X6M7xGyAS6d+sAwjhVOnmMRSXkg==
X-Gm-Gg: AZFdTZc8w4T24NsLkDsuegKELZ7mmkoxGKk5/Fg8l1TeZOCXEPPSYFix2ecv5EfM4nl
	/Srf+llvokQEbNyci9PsvtbjRLg2U50ubOAn3n9X3TsKdEjSz+IBiZOZLu+MoJc4ssFaBHTv4uN
	IEg3BTBxpyZeBa7Nqib6CzGkdifxJazOktggfjzpY0LzsJiEAEKubXo6U0kdlcOmK1u8Fiq70sw
	oEbHLUGzm6X27SLN9yTd501GL+JqsehVbvyGQ0UBYdGjbv+1FYtQ7JplxVsfOlW4EfACAAI+wiP
	aXWQyubGRlohtNGq3lXY9vvCuLhYisIE9LLufbMjPYfP1yraePR6dV3cHNbusO843HtvrOUGXNG
	wHSVOULRTpUL8/uPki1Iq34YebWlpPdZNf1AmstpU4H40zdj/TMvmukOjlyqk2d6aR1IHRUOA/A
	nmLH/dm7r7DC5mTeyKoDTgml8h/YP67fKkBzNpCb/rZxmclKJGg7egBaDLyt2wmkRZGmTME4Fcf
	ds/l41rvcCpuZCLeYM8LKLvTR4rZH5YG71sNLjd61psEoZ+tNFK1lxHzAEgdRJrCHaJbgojKWoF
	b/D+opn+jYk1nERqn8XxItWGaBiezxha+2fyNpeSog==
X-Received: by 2002:a05:7301:1929:b0:389:a95f:28ed with SMTP id 5a478bee46e88-389bc560537mr2045288eec.11.1796807464722;
        Wed, 09 Dec 2026 01:11:04 -0800 (PST)
Received: from 10-86-26-218.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm5920891eec.16.2026.12.09.01.11.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:11:04 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] KVM: selftests: Close the SEV fd opened for each KVM_SEV_INIT2 ioctl
Date: Wed,  9 Dec 2026 14:38:58 +0530
Message-ID: <20261209090859.205245-3-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209090859.205245-1-gokul02k@gmail.com>
References: <20261209090859.205245-1-gokul02k@gmail.com>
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

__sev_ioctl() opens /dev/sev to fill in kvm_sev_cmd.sev_fd and then drops
the descriptor on the floor. open_sev_dev_path_or_exit() opens the device
afresh on every call, so the leak is one descriptor per ioctl, not one for
the test.

The test issues a lot of them. test_flags() runs 32 iterations and
test_features() runs 64, each for up to three VM types, so a machine that
supports SEV, SEV-ES and SEV-SNP gets through nearly three hundred calls.

Hold the descriptor in a local and close it once the ioctl is done. Every
other caller of open_sev_dev_path_or_exit() stores the fd in
vm->arch.sev_fd, which the previous patch makes kvm_vm_release() close;
this is the only caller that owns the fd itself.

Fixes: dfc083a181ba ("selftests: kvm: add tests for KVM_SEV_INIT2")
Signed-off-by: Gokul K <gokul02k@gmail.com>
---
 tools/testing/selftests/kvm/x86/sev_init2_tests.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/x86/sev_init2_tests.c b/tools/testing/selftests/kvm/x86/sev_init2_tests.c
index 87bff4fbb7ed..09c8d9620bd1 100644
--- a/tools/testing/selftests/kvm/x86/sev_init2_tests.c
+++ b/tools/testing/selftests/kvm/x86/sev_init2_tests.c
@@ -32,10 +32,11 @@ bool have_snp;
 
 static int __sev_ioctl(int vm_fd, int cmd_id, void *data)
 {
+	int sev_fd = open_sev_dev_path_or_exit();
 	struct kvm_sev_cmd cmd = {
 		.id = cmd_id,
 		.data = (u64)data,
-		.sev_fd = open_sev_dev_path_or_exit(),
+		.sev_fd = sev_fd,
 	};
 	int ret;
 
@@ -44,6 +45,8 @@ static int __sev_ioctl(int vm_fd, int cmd_id, void *data)
 		    "%d failed: fw error: %d\n",
 		    cmd_id, cmd.error);
 
+	kvm_free_fd(sev_fd);
+
 	return ret;
 }
 
-- 
2.54.0


