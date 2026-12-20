Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786759;
	b=5m8Aa6LAPe9G7H35c0EUwyO87qx8RQGhBvoAb0i9ejcELgaR0FTkevhhEhSk+B5VIvwz
	 5B1l9itEUWOViVVC/WR8D0XWmb0vUg88foAEASb+3Pe2ndM1EXsCe4HbjTnMj7jLk3J2y
	 cLX0bA+bert6jt9MDn5hGbu1YiAQv2o+HoXsbCjnXliBzt1nO/xkZPDbQtFAw3vCR34zX
	 hLme8LbxXf75T9B7M5Kvo1gyQuV+iCm7A40plYrBsjkCz972X8i+mjUfbjaFj3LgWKFAC
	 dwfvT299LbB8WOKHG1CoC/TdhZUDeZdenxJq1gqAMbBecMvKjOwQNURH9D78WLmDQhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3VrbmJ5fcvWScP8W7kEGTTolfgkgOmJQR8uGFRF72L8=;
	b=ZFJcn/QMo7aocN3zoL67gZ2QwRA4smOrqbZyaA6Ki/x0Iw/Nnv9IHzAXla88iUBzDPwM
	 tzVlvBFTbffMPWHS7Olj0M2fqdpyoFyQ2FVQdokuQ3+5WpWrsa+hFB1bDAGad0TaoKP/5
	 dQ516y5/Ho81x8YomW3BhoZ2nkyYz8QZ7BeKL/kW19p9Lub1WeZy/SgTKgeXRODhtZwM8
	 TAeo6U9nMR4ULo3uo7UPNmSJs3bUQRKai2uY9XiYaauUande5+LHfP+xAoU87Jmpi/HdV
	 aGM/MNgfu6mQq04i95+ewayQrNaLzGLrgWAE1z58g9l/qDF2Xt5p9HEbZlMQcjjaAXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Sz/rnDcg";
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17B8606A682
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 17:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F17B8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sz/rnDcg
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-921d2f3d65dso35808736d6.2
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 09:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786757; x=1798391557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VrbmJ5fcvWScP8W7kEGTTolfgkgOmJQR8uGFRF72L8=;
        b=Sz/rnDcg2zpalgqmIjTWw6dHpZN3Abps6PoSuVhTl6SZW3tKb6G21hyr950fqLLbDt
         M4WExB6IXJJsOTQiFvEq4GYnxagod09m0ASVZyxY+vRFAbmf4VCdFgbz1S02o+1+ODvm
         eSQ+r400+EezXf62S85NEao6HD98gtJ73Fh0P0C+wG0wcC0wKW8lzrcORTH5kinVb/4o
         GjOlRrtVYfcVaduEBrsIUQ9hdq5xoAewXG50W+QJXSSlaUKt79W1diVuSy7G4lkYtLYi
         mKhwJaPIDqVvwXtHpqPyyfO+MGr4sJDh+iIbwHw7nv3Nfe5NGzocgNmp0IzKjhZ3YNDL
         Tn8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786757; x=1798391557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VrbmJ5fcvWScP8W7kEGTTolfgkgOmJQR8uGFRF72L8=;
        b=f6pYRfe/2SiU1BoEzRSIzIAZpm2nN1EFTAYwmwqL8/TH4v+RpUXeiXD1rMPRivg7xb
         XcA3sklWsOd1GEX6m/iWA6iCS5aPiM0Z7sPPENI7uosTH10tjHdNEkQLZ5hBEicd4dLb
         XOpU3NqCNpSV6zYxzpBKYjhvoDp9Yowf9NbeoGowyFaOLZcm6XM1Q0Uny2D5G/IiwLWp
         KhoVN5nvhgp7fuiby+XhngNvL0nhEaDjwm1jqZn+/DPrxaz85jDLWiW/EMFem67cl2kF
         8owmRD4cuaNnFLCHZj1YYomwiFvS0Wu/sRt17FncwkWQeb5kDqadWY6IPVO4Yj0AN/Sw
         4Osw==
X-Forwarded-Encrypted: i=1; AL+hErGP8RuLMJY6mK55oNND8L09ROHDgnbPztGqQdOjXj9twd0ctZaHMTrMdEnytwS/rG4UHLWXoSg6t/WvqpfgERE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiSDMIkn/GWHdR8mkOBE8LxASwO/ztH2C1cuJPzr7mrIgU7nlx
	jzshoFkw/2eUUhmGD8kOfEbDkSceThZBZSTaq/7l7pg2mget9gI9AOfr
X-Gm-Gg: AZFdTZdc8aRUuvgEcmmDP4td5UsSlXJT533Mdsto/TupL3yfHOLi2nv5eYk4AVeO1yY
	QQ+ov4lyHKL0hPgCASmMFoPTwp6TNbjBN9cFlYB2XDW43NS4dTXNyqb+WfNDLeq/e29x7IXMprJ
	FOFzlvLX4FMqPZAkhwXDMHbqDjwDtqZtXW5sk0OU/PozM62GdZmW7TNfdG94EcxHcarHB/lICJ1
	nh5OKZxCP5HrKT1ECQl5MioY/RRO/bdRVUwJBUVkP42AaBqOoyDOnWK6q1G1hb2USDkOkSgUbTY
	N6hdLYH9qDDK0IcLJvMN43AE+hXTdRPRtjjPQ87DI6EPSZJ9ewiGiDw6YPBtedJZJsrUNLE/PTy
	JNmucIia2TQt8YRfKx+gpTYlHoPtP7vtpwrkSZoTrB60l4SQe3uQObzrnKAu4CyQjcrpuvcSMwL
	tmM527zhRE9fN1zMIrmxLBtrrgF/1bbyKoYZVsfyACjjCpWh41ZQdembNoSbpQOs1hWB0QJKhjg
	fvdbUN1vQFKdQAtu1IEUG6CLt2MGK6kpGmwBzqg0axSm1qg0ivILFYvBxGM6M0PkNio3l7HhBna
	EYAwZzRPsl9yyIQAguB4iousUFT3Va/NNgZU7to7KBJQNs1E942KPbKCO2R6Yq6NWQJHU7cHb4g
	KkihPFUu0hUmTKIVhHVlPWC+leg==
X-Received: by 2002:a05:6214:20e6:b0:924:89b6:4025 with SMTP id 6a1803df08f44-92489b64187mr25392256d6.48.1797786757033;
        Sun, 20 Dec 2026 09:12:37 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92482a5bc04sm19464686d6.16.2026.12.20.09.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:36 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] KVM: SVM: Report event vectoring error on NPF
Date: Sun, 20 Dec 2026 20:12:27 +0300
Message-ID: <20261220171229.35156-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220171229.35156-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
 <20261220171229.35156-1-ndokutovich@gmail.com>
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

npf_interception() treats any non-zero return from
svm_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest with the pending event still set.  If an NPF with the
reserved-bit flag occurs on an IDT access while vectoring an exception,
KVM re-enters with the event pending, immediately takes the same NPF, and
loops in KVM_RUN without returning to userspace.

Do not shortcut through KVM_FAST_MMIO_BUS when
svm_check_emulate_instruction() returns X86EMUL_UNHANDLEABLE_VECTORING;
instead fall through to kvm_mmu_page_fault().  This lets
handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first, while
an active MMIO SPTE reaches x86_emulate_instruction(), which prepares
KVM_INTERNAL_ERROR_DELIVERY_EV and returns 0 so KVM exits to userspace.
Keep returning 1 for other non-zero results, including
X86EMUL_RETRY_INSTR for SEV-ES.

Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to the fast MMIO bus")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..65eff5793220 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2039,11 +2039,13 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 	 */
 	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
 		const int emul_type = EMULTYPE_PF | EMULTYPE_NO_DECODE;
+		int r;
 
-		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
+		r = svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
+		if (r && r != X86EMUL_UNHANDLEABLE_VECTORING)
 			return 1;
 
-		if (nrips && svm->vmcb->control.next_rip &&
+		if (!r && nrips && svm->vmcb->control.next_rip &&
 		    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 			trace_kvm_fast_mmio(gpa);
 			return kvm_skip_emulated_instruction(vcpu);
-- 
2.43.0

