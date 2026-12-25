Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182430;
	b=G2v3SgpsOZWFb5VOIQCKYGrlfU10SBZnqi3PUgwev1vgJbRfeLJD7Zwrrj0vBHM2gKWr
	 O0TusDmfVWj/hxN/zOvmOMPmq7m5uJwvTuV/TKiAHgN/D7x3TPyHddUIyTL/hZ1T2lolD
	 HfnCrlKYrkkvYehCkrdaJiOi1Oe0Fz0wb3IY+D88LA9ydOFMXZb6tRU744X933QgQSfHh
	 pwvcpLzGVoGFX0riPnIPb0j8X9OpPgOyaI0lUD0CbA3V4edTm43uXu0o9N6EOpkzTESDi
	 F77Oi+I6jwaKMnxv+ntCjlY0lfh/AitPeeaKEOUu5+XM0hS2QZDei1W8KnXAMC3wriQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lvj6wPqz7Z+nckFQOx7wKter19V0M+fDDqmYzJgpKKI=;
	b=2MdssmOvzbLWcHLeMLBKskLvhIIYJrTl/F+9eKJ0bRuxvYxvsI9l/pV5OtFb9B4JZW8D
	 EfN2EBNROp5aBzKmyvvYNXryfh4sUt3yDtydSR1gow4RFfU5I3bUrnp6ACfrJvhlxsu8d
	 elM+fOMrJtPcxJENg44PLmtuaC4JvbQRFsCl5Yhcx1l3WCRIO5OdSKCn72mdL+Ns3wIOm
	 /RdNP0YtkzutE7XxGaxZcSo5ukj/THMcPsDxaIsoYh/uYxfipxMTaLj5NYScZ1h58XE0p
	 eMNeExD7m6i4p+QwRL7J0/uL5pDE5tm/bgsxS/fiUGef0u+EcpyLrz8TXzdgjs+0cfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEvVnlhA;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F28DD606A321
	for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 07:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F28DD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEvVnlhA
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386bd881d39so4242443eec.1
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 23:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798182429; x=1798787229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lvj6wPqz7Z+nckFQOx7wKter19V0M+fDDqmYzJgpKKI=;
        b=UEvVnlhAtS4ngggWqF/U3fP0NSZptgwOoun6q4B+8+uyVGXb5soKIj2qiEHbpnb6u6
         iNQTdXl5jGyHF3Qc5P0Yt9NxJrgA026yrqRXDI22Fzr/ugE0SoFkxiK6Xl+xpq3dZWEB
         0EHgJI+ZkXXr3GMgSDAgyc/OXxWJT+9FXfbjEmMdS5ao9IKwZnM6sDAWjbeo7gRRv+DS
         MBxfSRfjm+gcvRbAOn6YllqLC8frCQ8snZdocWLzgsx289in+n3VGNtrYmDDEPsebsax
         wz+6Fv5mmi7o5bU2CxPI19aIzQIlZ8Oa81+Xls7ja2rf9ujJOjtIhIBrEvgwn3neibIL
         FLwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182429; x=1798787229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lvj6wPqz7Z+nckFQOx7wKter19V0M+fDDqmYzJgpKKI=;
        b=TAHesMYNoz8LMO6XF9AvNsgitIVjM80qYyp7Va0uE3aMHLoX+4YO4AON9Oc5jjYzlz
         ZYeAsXqLUO+L3ITR4b5aRgPDP/v3GDT9luNj/PayMaZHg7ZdLydTLQUeT6quW+dQ1wOM
         3XbH5CETNWN2nG9WUeFFSCDHJEVUrPN052O0Z6ezRLXaYla0AuPA/c7ukqtmv9hPXPLm
         ohJhbRvC3jgIdMV7/Krds5RwmE6lcqK5JiKmeMYE2WAw3Ns2jqduQ/m9rbq8tLUlNOeQ
         cKhuNJMju7uO7eEr42SdKkzzfVf14Z1Xy9xyu9eIEBGkPCEOLXIvq1JOpeNqSHT0S4E4
         O7gw==
X-Forwarded-Encrypted: i=1; AL+hErHH10278ur9e2NKrmZLqEEklcCZCFZLlIZ+Y0+OEC9U2VxmLD9ePj/EemAn8YBQ3XNtI/X2C4KIiY6IPPwMQlo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKmj4XJsuP/xOtDI3vofdvDVQA3AeAstcC7MC2sqyiZGMe+Rch
	NZnM7gCTChZESVEnGX5jDBWatrZ+tm0KJs0yYBLEQtjAw/5mfebvK76n
X-Gm-Gg: AZFdTZfgvRdZFdWqwaek7CPRdaapNErncQlJSItsOJ+nAoMHwTvV1Ar4cOFJRBnMVJ6
	ZQOLWA2KyKVlS7Gwx78FVMA/srePwcy4kxO7p5gHwJUTTC/xKTTw7sbROs+bEgX4QSxNSKR9L9A
	swsgR70eCDiIxz71jlNQbvqy2mCsNbg0CVoiZKOCqnXkaqVqPtSnIe/VlhS35OheGLDS+R9xupM
	Yfdv4DhWwNFqfZt87nFG8bK2Pm/ZPl5upTKAERAJqLO3HcGA4hiXbcja2Xcv5JbKvLzzCGCszvc
	ZTT6cd5wxLfE4vwbq6FDTLgCuXspVoZzATlhpCwGtFsDq+SFiOGMYolFiiKI6VM7qbT8h2p8uep
	k+CNgaOU6tLzK5CUrhFOxZC1Ugjs8ApHy0ilhjO/w8wWcrI0f9SemOTIB7SuIle2oGi6hCsg+N3
	QFq3lFCiRfgLEp5ehTSMWDgoHTG2+kuf23+vRyvoSrs2mpligF00ij/w5t6yScxVox6CaWSVSWO
	PzsAxtAN/r0TOsRjppRnDk5shuxlU/ZPTgj3AIHMprwki6y4qrYDDakgQrsi9VHD545y9n1ajrX
	GErNFoWgStb8EtFMljQK5voVnEE599k7YsXcdyE0wWP9sslfyKU8CgVLTIMksg+U7w==
X-Received: by 2002:a05:7300:8c2c:b0:38a:44df:5d21 with SMTP id 5a478bee46e88-38b27905219mr15199449eec.25.1798182428938;
        Thu, 24 Dec 2026 23:07:08 -0800 (PST)
Received: from localhost.localdomain ([156.239.40.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm59770518eec.19.2026.12.24.23.07.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 23:07:08 -0800 (PST)
From: Dailin Guo <dailin.guo.dev@gmail.com>
To: Daejun Park <daejun7.park@samsung.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Andreas Grapentin <gra@linux.ibm.com>,
	Marc Zyngier <maz@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Shuah Khan <shuah@kernel.org>,
	Nina Schoetterl-Glausch <nsg@linux.ibm.com>,
	Douglas Freimuth <freimuth@linux.ibm.com>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	Avi Kivity <avi@redhat.com>,
	Dominik Dingel <dingel@linux.vnet.ibm.com>,
	kvm@vger.kernel.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Vivek Goyal <vgoyal@redhat.com>,
	pdaejun@gmail.com
Subject: Re: [PATCH 3/3] KVM: selftests: Verify the access type of faults handled by async #PF
Date: Fri, 25 Dec 2026 15:06:56 +0800
Message-ID: <20261225070656.94723-1-dailin.guo.dev@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223-kvm-apf-read-faults-v1-3-6264215e2c1c@samsung.com>
References: <20261223-kvm-apf-read-faults-v1-3-6264215e2c1c@samsung.com>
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

Hi Daejun,

Verified x86/async_pf_access_test on Intel VMX in a nested L1 guest
(Intel Core i7-8550U host), based on kvm-x86/next (692aec42b449):

- Unpatched kernel with this test (kvm_intel.ept=1):
  fails as expected ("Guest read was a write fault in the host").
- With patch 1 applied:
  passes 10/10 runs with both kvm_intel.ept=1 and kvm_intel.ept=0.

Tested-by: Dailin Guo <dailin.guo.dev@gmail.com>
