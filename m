Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945270;
	b=WfLqR6l6CF0QD4jxBwuTEAdkoPZvh90QuudUi1IxCqaYViWbQV3y2DprCK/N7vQmF0Qa
	 tClEcsAWkGGsclJ+wHSg54ACMp0pKO+52nTxwGtcbliD9upK57wFiP4ixPQlKB9kVPn3w
	 YhwF0LRlUhOj+lLERLHFGfesOclFpGbjKGcr7g3c0PHyz5n7dphq0gDYUnM0ZeZl9wuBG
	 VPfkaecXXS/eLX5+MUO/IKH9Mhm0S3B7sChHXvTilWYQko9C/PkLsxst4XPOJCcRVbTYW
	 j+Yjxr96hanbitOgZYgWz+wZ4y8GYII7QL5JQXDaGVPuV7YWcj9NQWvq8N5LUPLA3Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=YrfvBXx9luQuGiyNHWiiYqez+PSeiA1NUr7eJgwrjM4=;
	b=mIqzpliYsqRG8ejklnrTK+NX86AXEznE0pNEu4GNYBGwY7/dAU3JDB8V3S7OUpJJAoQB
	 EEfVzfz7p5EsRIKII04IKuGh71BWJreBTsK2EvF21qtsqJr37qjm31xYFcpkbTsEx8tFz
	 nsG9uNJExhhj2p2XHtd6c21e//pP6FmZ6OJVEeGi0Bnl8gUrSX7sDuJzXQPW4Z1EdrX7c
	 H5zgboRhyPTm//tbq/2pxlepKyeZJuVc8mCV/+Z0H/hue3hcEJL88VRG67Xm3bRzB69Qo
	 yjMZxtYxo3isRp8S4zZB8FhvDcw0zNSrBpb9r+H3VBePQPUsja6hPsRS4vowQh7RwvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5XwYleT;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6262606A31A
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 13:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6262606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5XwYleT
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso527477b3a.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 05:14:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945269; x=1798550069; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YrfvBXx9luQuGiyNHWiiYqez+PSeiA1NUr7eJgwrjM4=;
        b=W5XwYleThHVNUWoUJlfw4v9o4QryJgH3fL0eb9siPkGH/I6gnT6J1/8HcaSRCe4fxf
         5UcVsLH3V5CHkm3Y+/HJPDwxhsIw8RCjhIyVZeiMUR2wvnUzRgdW6FQU7LsbMbU/Z5vY
         zQcCg6v43uFoVEH/cQwxkn+EgRJGRp6sf0DW4bJjopJx4p8t7gJ0CHyMAEYigW/RyD2t
         0mcSVs1trGqxxdQr2Fsws8pmnbsLn+Vhn9VnvD2yRBoO3NHLeefBQTJ0R1HBRAaTGqqU
         G3yrHKrGv89T5vN6y2RDpDRPwYJvKzHmuPJrqexqWBelR85+QtWPCJqoBEWSeLYSB8K4
         iP6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945269; x=1798550069;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YrfvBXx9luQuGiyNHWiiYqez+PSeiA1NUr7eJgwrjM4=;
        b=aQcmw++5mTVwKhiaVnjF6AxkK4hMhIAlSqmERsB/yx79Mu9exxOoWmltyKc3gXKh4Y
         PeBNUAmYoJMXG1WyBxdYOtzecKC9njEoaAadBXlmPPdkqneI7kpz0xTrs0u+9HPY55Ci
         0cY+20TO/cO+Fwu/zOnqVfIa9rrgXfFHYroSI5paYE9AGxLEbKhI1RJriZXEElmDWLpH
         f+1WPjBeIYQS3um9NUNoqRPqPFsPCfBp37X0kAvp59w/lBkNaqpo/V4dOYzfU1amtdfQ
         odnZSs47qKFIEUMquqCZq6Q7gF11PuLwuhfQbJ/0Gd6XrcgHan8HXL+5ohU4gxeaBA2P
         NGgA==
X-Forwarded-Encrypted: i=1; AL+hErHb9vflML5Cn/xeOdv7zeZJtKB53TuvGyuNcETlUhAhM8ocWjmupbzfp/t6kjGvfbJVOTN+HKn/YpS+gfFy4Fs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMfdSC8caIZpjRzV4U8C60aCdbfCwqTyaZqBHeGeoQE0t1Wm2W
	SsALRIGWbTilm/gIXNH1q65CF9myqivGON9Y+BL/Nd6tmsl5s86nF2Q6
X-Gm-Gg: AZFdTZeta9QkZvRERBSnIt39bI7894ggh+LKUFLOb/csWt9oP3eYQw2x+Hu2/Tq1BpW
	AGEJP2lpEwSL7GSPFw2wpcja6KT7daZvOtmV2KfHQyQQwVrcA408rTkpkfpvg2zX/xvCPmSWUta
	9PJLPuKiOTd9epXZI75+0aH1uO6IIKb6s+spE50oBVWlAhifxxrw31SRGBa8m+E3QvYwPoNECU1
	U/JujRionvmBHRghZllQdJFeuev8h2YWSlOKQmOah/dzTtIrodur6rIrRo7z7fTE1hw6WCHe52l
	A6oF3XIptB0I9GvvGcEf8SAgULxYbBDZDntiVNoY1cUHL+rFVkOMA396qNq/ThHRE3X3uZqFw+R
	O11RCOjCmjn71JqOMpZ7Pd1ji+MTz2wnrwv/6Xa1NRs3IfMI6abMjvma0HmXi+cEVwfkJv4vgk9
	Wv0rrZAYT9kNEz3b4IEVYiBnwrXpldcNVlbHcwFWO0QqIJ5RwHfl5lJ67PPRNT34zCSvoyjolUe
	ufCCQWXUOCS3iiFr3xo8dUf1ZrfYYs5gUQG4XwsxcMEMbPh5JnJhlejrRwzOM7hhppTxvPo2/QD
	AcfF3fUQrG9dPYvn2IrzKTZ1O8QuWc66lZY3H8/MrfZqCccJobhB3er0vZdhnzlIAQ==
X-Received: by 2002:a17:90b:1a8b:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3bbbb44f27emr2018216a91.18.1797945268895;
        Tue, 22 Dec 2026 05:14:28 -0800 (PST)
Received: from sregs-v2-outgoing.eml ([211.178.18.119])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm10847309a91.5.2026.12.22.05.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:14:28 -0800 (PST)
Date: Tue, 22 Dec 2026 22:13:28 +0900
Message-ID: <179794520856.3191.6530886464594825187@gmail.com>
From: UYeol Jo <jouyeol8739@gmail.com>
To: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
Cc: seanjc@google.com, pbonzini@redhat.com, kvm@vger.kernel.org,
 linux-kernel@vger.kernel.org, tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
 dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, amirmohammadeftekhar@gmail.com
Subject: Re: [PATCH v2 2/2] KVM: selftests: Test the sregs round trip with
 CS.L=1 outside long mode
In-Reply-To: <20261219231613.308122-3-amirmohammad.eftekhar@cispa.de>
References: <20261219231613.308122-1-amirmohammad.eftekhar@cispa.de>
 <20261219231613.308122-3-amirmohammad.eftekhar@cispa.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

>  - nested SVM: L1 runs a 32-bit protected-mode L2 whose CS has L=1;

I noticed that l1_svm_code() sets CS.L but leaves CS.D clear. With
EFER.LMA clear, that gives L2 16-bit default operand and address sizes.
The in al, imm8 probe seems to work either way.

Is there a specific reason to call out "32-bit" here, or would
"protected mode outside long mode" be more precise?
