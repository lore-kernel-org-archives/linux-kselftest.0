Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798871502;
	b=fX7UL6FZAFzFxMKXRg4sI0g9H6UGaQlu/iB2fENn1vckHyb0C+NdfK+zwoBSN9/NnlXX
	 DAqEhkAy2YNJi4nGeBbncjz31qQcHxPzwhnK2/4HxjcOP30zYi2/6hKPf4SQcTL5P0KZj
	 gf/0mGmfx4xySSlnzl1pXEic1meoub7xeY2mE8g0MJOa89fjCMAFjw70tHQTJOBws4sOg
	 ta0Nn/XrYeMBNoBLLlxK/+RXfiaZme6tQ5yrz7N8iL7DQmkt/lbUVC4oW8riL3kpIWLTX
	 /0H9NgGNNH3j5rggugx8BLzu9LH9j1hcYRV+I6EGV/LJyQd0R2hWhGZlIBWkou7HYYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DeJqV25DDy/+yJd/N2ivsL/EjItVZ6zSPTxtP7msWY8=;
	b=1kaBdsJ1x05MaqEnVUbp9gy7JtFsH7dkR64z49PSvS2ihd67gyqJUyrp3RCy4WyVoE+L
	 1CoolFzjl2Js0L+viKl9lEZq1qp+xu8RQoVg5V5QtlL+nX5oN6BjSZ2Hwf89xralUf1ts
	 99Af0RdgLqNva1x+BMK679IsIDuje+1n/G2pMMdM7X+iuJyZRgMb5Xgjw1AR//5xgSa9O
	 8voXePqBuonIY6KH28hcFS6g5hp56BlNaGnhoJ2rYdo+UoX10ljDxEiDJM+AMpQOehpD6
	 rApCVWhWAby2xbr/3GIrmme54+aXTs7TkKtNk4N2ec0mY6v45NCKdUJaBs26Zdholyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uqR/ljrB";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A011D606A685
	for <linux-kselftest@vger.kernel.org>; Sat,  2 Jan 2027 06:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A011D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqR/ljrB
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so5041809f8f.0
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 22:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798871500; x=1799476300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DeJqV25DDy/+yJd/N2ivsL/EjItVZ6zSPTxtP7msWY8=;
        b=uqR/ljrBZcrse/rSvNZqpPNhORsNhFhGIRKJ5hJ/q7YcKzchvb1bcjV0rklat++sQ/
         5sPXyt6fUVYlw+mGslE93rSeDV7seYKO7Xfnrs8yzM93d9n54NMoKGYGxV1H+DpKtoKE
         EoDseJnfyP5naFgynd73N5KxAG/3Flm8JYS4414dfQCWHO3sbhsd59AndQZIGwMIbnO1
         UcyT5D8p5tItyQg1yaYWhyrIUGoPsy09BWnXLfu7GewfIadGZi84oud0wWdCxjhm3udI
         D6HdKnlEnt+QJIKzpiSPileLRn5wryjo7mARwwFxQRZnYVqskohfP8+jBdAiTfBwAiIa
         +P8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798871500; x=1799476300;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DeJqV25DDy/+yJd/N2ivsL/EjItVZ6zSPTxtP7msWY8=;
        b=l+JPD2q79lHHtQZYNzyaNAbQQMNN1R1DRyWIQvMK+OBdqcyZ9gG9mHLkBm8rV8FxUk
         tQ4BRyrnOjeie34iyIRh0275pcms7wcRC1rchZIkEEL938oSQpm8n3yMxKHpSFwclPec
         Z24vGyB98rGhtktM7oe+dy6gTDbb/iIb+V+MHH3T6cGr5A0wiUz9szPi51+gRuuXKPB1
         pkpiDiR/8Z2tc/KCN2odXQQjbNTLD6RwTpluK0j4QrK/VL9hxaZPCYETGvsS95bMskFY
         IWx6h1NTTbgMPert32/QPMck+kvTt1ukx6F6eTshM6IwfuMwVxFbXUzkP98s6vu6CCZ+
         5RpQ==
X-Forwarded-Encrypted: i=1; AL+hErEvxNI+YWPFrmCe6zVQ7+PbgAMlRYjA3UhE+CmxSz3Iz5M5YfVEHiG6fN1OrbCJiPZmeCnE0M7uItGZx+gZpuU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHzpp7d94IhJGtNED1+p0iToL7C5tRJ8Lk1+p4jG9UEseS2JBw
	LKF0w/6THL73QkEKJ6Jjmafb9gF7MS/ERga0trjUpwXexUHe/QiCSjGv
X-Gm-Gg: AZFdTZfiGxdpa01quBN1J7W8Gk9t8L/VX5k+xWb+IBEGAojZz4kdJ6iLmDpt9Rh7yAI
	4FQuDS9Ok39vDuSWau7bgTiqpHRVoOxaiqAHKPRTVThT3VwhKX6xelUGoUUG0Y/paJ+hOFM5/7r
	ggiuEekZVmVv8rmP8EEnZUOf27WpCKtccfwSlJNCiAiikMYuhgLnCbn7ATPB7UiqtjkuobD0Z60
	F0680QsXwmSltqWgUNKDksBu4i1usM8c9Jf3ROsE+Plej5pKIeaiAR9dCYcwqB6zUtMJcEXz9qK
	u4vtK/jkivzJu8Oj4ob5krUvie+x98rxPykbXaKDKLNS6klsHNq2OwCrdHyaZu2ff3mbemYSb9t
	1RIGLAyL4pGsacBwEXiCZwnfW76rhX2UShDQF2wDQSawolRnmxdCox5jPxnz6mINEfjIJFA4IkX
	zhDLVdPSSrRdUWEuGjKWzk1NF/QQRQDLx12NVwBEZkw11jiEg93/S+3jdqUYAYliZDI1BNHsII0
	SqkIxvnANV4rx67Wjn0zZ7VY2CDyxKm3WJY1/rtnpdckbt6J7SarVxVAZ1kr7d1tbHlOz7/+9WC
	qBTcHU8ViyUgLBWZaNI3HI3uNLw/YU0nkv6NcdjZEAhcEGzqsAgy1X7SPoeJ3woNQhdYUOroVQP
	23u/ZiW0odXsPqw==
X-Received: by 2002:a5d:64c9:0:b0:4f0:42fa:8b5a with SMTP id ffacd0b85a97d-4f042fa8e31mr49081147f8f.3.1798871499844;
        Fri, 01 Jan 2027 22:31:39 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm68992526f8f.48.2027.01.01.22.31.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:31:38 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: sashiko-bot@kernel.org,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseebashraf091@gmail.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	haseeb.ashraf@siemens.com,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 3/4] KVM: arm64: pkvm: Let the host emulate the vtimer registers
Date: Sat,  2 Jan 2027 11:31:28 +0500
Message-ID: <20270102063128.319905-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-292595@kernel.org>
References: <sashiko-outbox-292595@kernel.org>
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

In the pKVM guest configuration HCR_EL2.TGE is 0, and then an EL0 access
that CNTKCTL_EL1.EL0VTEN denies traps to EL1, not to EL2, so the host is
never asked to emulate it. Arm ARM DDI 0487 N.a, CNTV_CTL_EL0 (D24.10.25),
MRS access, PDF page 11692: for an access from EL0 the EL0VTEN == '0'
check comes first and calls AArch64_SystemAccessTraptoEL1orEL2(0x18). That
helper takes the trap to EL1, or to EL2 only if HCR_EL2.TGE is 1
(page 16414), which is not the case for these guests. The
CNTHCTL_EL2.EL1TVT check is the following "elsif". CNTV_CVAL_EL0
(page 11696) and CNTV_TVAL_EL0 (page 11700) have the same order, and the
EL1TVT description says the trap to EL2 applies "unless they are trapped
by CNTKCTL_EL1.EL0VTEN" (D24.10.2, pages 11584 and 11592).

D1.4.5.6 (rule RZFGJP) is consistent: a configurable trap routed to EL1
(or to EL2 when HCR_EL2.TGE is 1) is priority 22 (page 7400), ahead of
a CNTHCTL_EL2 trap to EL2 at priority 26 (page 7401).
