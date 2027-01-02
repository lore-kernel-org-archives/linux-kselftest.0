Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798871477;
	b=CIKDsY0/vpLekOnz1Avw2kjMB6tdgpBOrc0rem/5ag9/GwhcMBAulqLVLvzZBNEsl9a8
	 DQ89FjvyKK8utH7A7vJudrK4IhjtuEWygHfGuDkIbkxROLl3O8cWVfA6N9iVkzC90fNVF
	 ck4f4yYDe/UZLyETdCfMTg7yJz1Bs9GC2hNhaSAdzDO3t9kcUj8bREC5nG8Eec4OyeBq4
	 BNw9Oe4h2/FHttTtzhrN2Q1uBi3X82gdIHgvRkJyWD9faIx2JMvAIq3oCuMEdbcSVkj17
	 IUQKLvhIF9XT7CvMqbk22vKh21mY07BTI5f8R34xaq6QkDUOtaZ+JUiutdIV6LhClJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5dOBjNXCPVMJHQhLJ353a1FVh127C8pt+wpUcRMvt4s=;
	b=d+CI0YiwwYOL7ZAGeAQtrDhZ+EK608pVuC/diPmEkuAsBg11I4zcXdHr7/YpnVzqID5e
	 vNQeZuQjg0knMAIluKm29JrKupeXzvbuXN7kV4PLRwMDqnuSnPuolblvJ7z/5FR1kjGcU
	 cm1TA/iII99s2S04KabEVER44vzMQdB50Gm8d9SaZGwdpTM/jCcZwDTeawmFPniXqRGcq
	 PZuwv8eSCLJUmgdIqxpifA1Qd6tmncId1S8L8XNQKhQgyaeOn0egomy2evpoy1V31fMfv
	 SSpQMhU2/in80XBD64/9H2pdaVtqVDW5Dmb+m0FlIV8d93iMAUdOmXf64ntLJZjX+Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iREd7rCP;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA68B606A685
	for <linux-kselftest@vger.kernel.org>; Sat,  2 Jan 2027 06:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA68B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iREd7rCP
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so75535885e9.2
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 22:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798871475; x=1799476275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dOBjNXCPVMJHQhLJ353a1FVh127C8pt+wpUcRMvt4s=;
        b=iREd7rCPjJcQx4zS8b39KZp5kOF90JB0OpDJ42R8qwQQtqWoz5Q9l+SDuOD0LPYypS
         vtJpNnJ/s4FEwTQugOPnuIyDfcsDWs9Ta52B0ZHaX2AjqHRRdKlDZlt0Xh88wKOR857J
         C+wHQWSaKJeLKnI0G9JbaO+t0pQO2OaZsK7O0pdfw1or8bLkHXS5oXtNadBY/L1sWzMB
         Rlk1zf7DYs/pDqThiPPSJE4NU0dGkZOnaQz2jWs99kPcvU7ZLN5Tz/sDMirRuf+arAQR
         mMbbtfOw7aqbO5cqVoDZJngl6CorjpRHtzcCCTpdSktaHfR/MfRfInqchhDRSPHDiCeP
         wLmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798871475; x=1799476275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5dOBjNXCPVMJHQhLJ353a1FVh127C8pt+wpUcRMvt4s=;
        b=CWvHhuiDCTX23c4vlvBklGc4F2upxZcBRdsEB0gTzMW9XR4m5tY8C/2ibKsg0HDFkX
         nrWZYo0+nTc0SWKUIm4mwx/L3oznvuVyb4+p0+2X0KTBKs5RGmgk9QgwLuMz+x0d7CNN
         WCF4bY3u9OSIL+SqHr12wDzx5+8kVHYYt6POuTkmpAZ0CRRvPt6Eys1InJpHt7gonZiM
         J7GKNVApyyshPFpuH7rqsOhit4+DMW4S3jzNyotVINb090DevYYlTpFjGctway5UIjJ3
         Yublv0f6u49Dn/dxgDNT9wKXuDqtRHI+AL6a5QkqUC+64/5FOyytrHhUVZz5J3z32VDD
         74bQ==
X-Forwarded-Encrypted: i=1; AL+hErHhoTlNjYIfdDD32r4+HPNiqCVfIGEhQyQTWIHdVmPCHOz0XLyMhPPABwsJli/ZzRRGY4lAhumnVTYraynWTZs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpUy8zmJ58qe5xUU96wBq5MvOxUrBqDO8J5xyh6JaJFtSA8zVj
	LK5eUtyrMZTB9u5qqcMALGFHaCDGjf/YkxPM6tclUO4mHsYZQjc+xO7w
X-Gm-Gg: AZFdTZdMFPy7pcuhm5c8W8gxU22rv8C/tT2pwQlBO9j2sC/gfbThgdh2Wk+Ec2Hl2hc
	R0UfTo3J8JQwY9zRthNocmKjm/fKNih89oNWaAaURMNcJ1Xk3apzS0ViEJ+HZNQznBbJujHEVGK
	ppj+WSPaZ8YJmzzMAos5oJ/nji+m5TsSiW/12PCKs9+vfHJht5XRjI+T32ZZPn/Wuah4MW7iIlq
	n75clcawBzyauerkImNkKXlxbf25X9H0TjX7SwG1q5Cg5I1s0hhZW8AT1zrn1gR4R392yMUxQaF
	DHqrcj/FsgVPw4+7F+nS7MX1ZuBAtk2hRhnSkhsx78FsVfIh6XDt6qVuPVzkGBsS3LX0vA+JMLY
	Q1AiIAZ//m3KAXUaBsWBUPNwujoZDI5CGARia8xUqMSis9v64IGf2j2WJqMmznPlACbiNlxAXLJ
	jBGL5k2+7kuZmgUsJwaY4fRdSZr1ESqX29/mJFe6xYTQZVoWb/xqM4PYlV7XieUbSB0awOo73ml
	esI0GHLUFBKMuOjMZ45qrhO6npMmsJRcZwkL9p8o45qb2F4W3pv2Hak7Ib16q6BRlbUI27KzuJU
	nw+TTv7BMYXY8BXilPcNit9hyKj4cuSWuPi9MI59qp+2cjuQ+RXfDWDZ/aQVije0EoLscvgYu8r
	9qXrPkJsc5gGJ2A==
X-Received: by 2002:a05:600c:8b85:b0:4bf:320e:f87 with SMTP id 5b1f17b1804b1-4bf320e1018mr320424285e9.11.1798871474823;
        Fri, 01 Jan 2027 22:31:14 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm772090545e9.5.2027.01.01.22.31.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 22:31:14 -0800 (PST)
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
Subject: Re: [PATCH v3 2/4] KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
Date: Sat,  2 Jan 2027 11:31:05 +0500
Message-ID: <20270102063105.319632-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-292613@kernel.org>
References: <sashiko-outbox-292613@kernel.org>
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

The repeated offset read, the trap comment and Kconfig wording and the
addition wrap will be fixed in v4. On the other three:

> Does CNTHCTL_EL2.EL1TVT trap an EL0 vtimer access ahead of EL1?

No, with HCR_EL2.TGE == 0, as for KVM guests. Arm ARM DDI 0487 N.a,
CNTV_CTL_EL0 (D24.10.25), MRS access, PDF page 11692:

  elsif EffectivelyAtEL0NotInHost() then
      if CNTKCTL_EL1().EL0VTEN == '0' then
          AArch64_SystemAccessTraptoEL1orEL2(0x18);
      elsif EL2Enabled() && IsFeatureImplemented(FEAT_ECV) &&
            CNTHCTL_EL2().EL1TVT == '1' then      (wrapped here)
          AArch64_SystemAccessTrap(EL2, 0x18);

CNTV_CVAL_EL0 (page 11696) and CNTV_TVAL_EL0 (page 11700) check them in
the same order, and the EL1TVT description says the registers are
trapped to EL2 "unless they are trapped by CNTKCTL_EL1.EL0VTEN"
(CNTHCTL_EL2, D24.10.2, pages 11584 and 11592). The trap helper sends
the EL0 trap to EL1, or to EL2 only if HCR_EL2.TGE is 1 (page 16414).
The exception priorities agree (D1.4.5.6, rule RZFGJP): a configurable
trap routed to EL1 (or to EL2 when HCR_EL2.TGE is 1) is priority 22
(page 7400), and a CNTHCTL_EL2 trap to EL2 is priority 26 (page 7401,
"CNTHCTL_EL2: Any setting").

> Does CNTHCTL_EL2.EL1TVT trap unhandled AArch32 CNTV_* on AC04?

The architecture does trap them (D24.10.2, page 11584): "In AArch32
state, MRC and MCR accesses to the following registers are trapped to
EL2 ...: CNTV_CTL, CNTV_CVAL, CNTV_TVAL". But the capability only
matches AmpereOne (MIDR_AMPERE1A r0p0). On that CPU (MIDR_EL1
0xc00fac40) ID_AA64PFR0_EL1 reads 0x0001000000110011, so EL0 and EL1
are both 0b0001: "EL0 can be executed in AArch64 state only" (D24.2.94,
page 9536). There are no AArch32 guests or compat tasks on these CPUs
whose accesses could be trapped.

> Are EL1TVT/EL1TVCT RES0 or inactive with HCR_EL2.E2H == 0 or
> ID_AA64MMFR0_EL1.ECV == 0?

Both fields are defined in both layouts of CNTHCTL_EL2, the E2H1
variant (page 11581) and the E2H0 variant (page 11589): "EL1TVT, bit
[13] When FEAT_ECV is implemented: ..." and "EL1TVCT, bit [14] When
FEAT_ECV is implemented: ..." (pages 11583 to 11584 and 11591 to
11592). So nVHE (E2H == 0) is covered. They do need FEAT_ECV, which
AmpereOne implements, and the control "applies regardless of the value
of the CNTHCTL_EL2.ECV bit" (page 11584).
