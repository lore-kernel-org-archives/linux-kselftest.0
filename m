Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116016;
	b=msIwks6wOuSKjCAqI/JCAnPvEdsk4M0EKWajBIFlYIwvMP9/Bj6OJLiG7nnSI0l+Vj0d
	 R4fXviiXJ2pHp3pLxGJH+PiCVSP+Iic3Jlt2oqlfTGek8ekqSOiUzH4REq9WhdQyioQoq
	 Ye+G2GyebODGZTP8k6GPAPONq2V65+S60F99bGMXCGnlnNbP5IT6josV6aLLL/9ropqYp
	 BQo7w6RgdPFoELnUPHmR3GZNfuJCvwbGn417usPqgtWA+kjB3Bd6bhWEGeb04lxv2JcFt
	 0+fDQnQ+EWprothNC+3mjkXPowX2hg0gxlVuuUbRiuoMbi8iHDkbzr8rGcMs4DSO5Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yYIjyygIY/QwpAXQkMexRPNEZ+UwuDW/92GJAz+Vno0=;
	b=Gf4in9UccS4kf2zR5N6vMnfGtUSeNpDrvQUmvHB9fL2r1t5SYeAIzuJFQ5V1RyeDBxh5
	 76iCGSWJAQUcVtJXL8Ux8hvCSMKCXtPOFbdbg97gRFpxGJWqiu2BHYLspB4r+CDj3mo8L
	 phQfEjxVj0g1jw/uTaMMnbUqEYRsySo/gzD712tzXfixBLlNqh5cIXBaydHADM/tIRTO1
	 Nsu3luFzW0lgcuassVTAYOK7xNK4UQnqi153RK/Z4uoIrRHcn3fcCGIi7vM37FoM5Gxz0
	 s8JM83grFqWAvn8SBH13Xog6qEHBFY94JBz7tyHRzts0TXfRvAPDauUd80GCJVlQweA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNkHefkM;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A84606A32F
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 09:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A84606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNkHefkM
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso2101701c88.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 01:06:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116015; x=1796720815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yYIjyygIY/QwpAXQkMexRPNEZ+UwuDW/92GJAz+Vno0=;
        b=iNkHefkMYpqqXXjsKRqXz0hVDzsRwR9fzpZZuK/SYGtiva7rWPdJV4EKkgu8y9uc91
         C7ZhFRbrVhw0b1j3U0VmI9MvzUMP4Z+3N5YtX8mnfOPnUKol5B2ITFXYIqIWcUFrq4Bx
         yOBJqKECkb+xxHK144eX3xT2rZmrHYj92RxbdlDwxdkSnMlJQvJhDZTwiWchCvbdLRIV
         ZyLss24M5GmX4MvtmmicWX5xJxdSgSdpeI0Iyn+oEtlcu90q3iXKqQt2D/U08OsVfuhc
         MMdRYawGMha/REeWsgYVxehQLyIzj32RVQsb7p3oVPw03mogsYtZ+pD8r9ULiAi5wsCE
         Calg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116015; x=1796720815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yYIjyygIY/QwpAXQkMexRPNEZ+UwuDW/92GJAz+Vno0=;
        b=sgPmrZxRO/i5AAGpPpmbCGqMrpJsG/kV3EjhugR8Po/Yk4lxhZbjUzvj3WHXOEMsVJ
         bemFNYAus45wsZQZK9i5OTcwmvR9DbmjR3W21SNVoNS44dwNGhNCcvyeh0L7tM8VwW79
         PeC9RcB3Jpgve4hAfREryJWK3FeFFcdBjRh2l1Nf8O5UlHqYuZy40TPr4czU6AgCc/Mw
         4d2dDPS3UxX0V0TSQ5i11k7ycK7gbgO7+cdBwdehbHL569FALRkjVlE1VaTQATsagCL1
         WK5XrAD86/gIYduN8r+50fq2CbCybHkAMW1IWZmlbOtfJsU8Yt89+tNKznlc8HYhz+hB
         4Dqw==
X-Forwarded-Encrypted: i=1; AL+hErGCUn7sbhw3ZzgcdDZA+dR6EcBV7ENt12ovncclHXRMI77C39j/qdbXfamOnp5d6x9KlG13yWFGBVH/aesDrK0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ptw50QIdfZvaiTYJjBlm16PA6dBf8Jtj3UojI9oSBfCeEw/XI
	cHTaI9I2Wd+bLNwh8810foub6rB7iKwGeOuibS5XmWS/zZ0pUSo0VJyfVrgmgw==
X-Gm-Gg: AZFdTZdGUsa0p+GbL2KpZZpObJrKm9KwXEJh7uczOasE2V/UloAf2A+siRoqzVsTH/6
	af/7iCRZvxSbSbQOXjZhxNXyz7HXB5SeKXPRLm5fzlQToJE8waS2y8Q2RGiB0DxbA/IKTe3bdm1
	nFMOxXsSmLcLsYevzcEhafnIDmc8pkyxXieGPDxfYlozmBQay9NY3cklrR6YFvCZS+hkR5rG0a/
	jMDUQUNClrUXqVN2PxQwg0B6PO4GgwJM7YdNoyK9zY5GN8ZVlm/zYwgD/on61EQa/fH9mGk3Ut6
	68ZsI8gI+uAXOYomKMr9nwSgGi8P7OU2tJeVgU47vpuYI75LV+nR2sEyL2WcwEn+BlGGVgGscvc
	UZiQxxlVPvSSM0dilq2hOnEfVZJVnHa2cUBKSaOfq98RdmordYXKf9rOjzgFPxEbGrRQ8RtX1tk
	LJBBk5zDCleP80KY/YW65xS8Pw6Ucmh1U7uJCm+aFp4g3+nufObFvH5yUCtt8xwL6h49vC7Z5Bq
	6vLSQkFbS9WYNlYMD3WqDY9aenj0wjT26KpZHQ4z1Jh9dX5ZPYpCxFiK12xUmCh0ltV35XpTkQH
	xrJUbeu5TpaLUJbDMlaszDEZAW8eUE+EoisV9b9B+w==
X-Received: by 2002:a05:7022:3f07:b0:19a:8e3e:530e with SMTP id a92af1059eb24-1b5568650c0mr38551217c88.8.1796116014499;
        Tue, 01 Dec 2026 01:06:54 -0800 (PST)
Received: from 10-86-27-207.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm103317755c88.5.2026.12.01.01.06.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:06:53 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] KVM: selftests: Close the SEV fd opened for each KVM_SEV_INIT2 ioctl
Date: Tue,  1 Dec 2026 14:36:31 +0530
Message-ID: <20261201090632.2482795-3-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201090632.2482795-1-gokul02k@gmail.com>
References: <20261201090632.2482795-1-gokul02k@gmail.com>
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


