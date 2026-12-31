Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728227;
	b=yYAzVEpqsMkeNSoWUJjhqD9NKCOde/MlF0dy1P8NAdXj6LUjLVjIgeIA9U0jsIPQH81S
	 EGqCjD7Ud2sYsSt7VMQ7o+5ycRUm7YAkPnKlFbszKZWkSmia1IyVrOYTh0dRiACXBAfA7
	 cc7fdBdDQd4161MyA9nToRbzmj7Js/YN22rCvWjecUiNkLMK3l5L43oxWVYbVxoxGEZgy
	 5EPdHc1ZpctQg8FU7f6fFPDX5QTzV8IkxZFyYd7nXB9fnyl6+sCkiHLX5JKP5kah6s+UX
	 3dmD2jQm2m65jXmRfih1Qfywsfpf0HyZ7fsS4NkXWcJHY21hbXhPwJFMvZPiN8wgg6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aNbtNNqfVqeyDe1h3wWk8Nfd8nmyi40BnxVu9QZk0rM=;
	b=BvPDKYmOjxhaZ2r76f1wW0HPbx8w2EbM6uGFngEQC4GWcPs0yRggarNZhWDiXGZA+nIM
	 hszMWPCvFejuQk268gq6WzK4PC7J8FZNXFJkjLQdhTqknVQnzQEhYbzFws51XqUH+4AYg
	 Bv3Z5GFKrGB+kdkHA2oBCWvPbjtmkvM4qokc9XqSyyWyVLPqQ74bk6oIfMYTMlfUW2g+h
	 j73RLnY6qPzeovtwHGyHSgSAX3IqFhmgIUpVESi6S2ysvQHwQuuSVdxJR3gUXO4Oluj00
	 sc277adgut1GMlpbyp+Iq0zRJsMBg6meDVUnsK5jP4aL2QyLyPYaxjlfIxFXaACaysg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaSDQ66X;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C9A606A684
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 14:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9C9A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaSDQ66X
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so2875519b3a.2
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 06:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728226; x=1799333026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aNbtNNqfVqeyDe1h3wWk8Nfd8nmyi40BnxVu9QZk0rM=;
        b=XaSDQ66XthZKUQs9+cVX19h1aZHOnvbDB4n3uElyBbGyrrmNJAFyNv+4jBY6GvsMA7
         mgL9Ez+oAea8fdzrIMxuzpBZK2BGNI7pLmvAZVRWIjWP38q06+vIFMlsuXwRzqc7or9m
         tbyjgXjYedJ56k0ZF9UDWT+IvnVgr9dGWHuJxIvXkj09ywOVRDPP8cl9PiPyEQyF/5pu
         vppf2PcLuFhOR2AiHeR3ErK7DWCbVNpBxPhGjsIwg58RZAivPdpw1UzBBL6xA3M0IS2Y
         ETkHKc+b9bf/7HlGSafw11uU1c2M8jA9iSjhyR6SJKEUtzPb+VgUqkgv6X5vd4Uqu5DC
         +NFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728226; x=1799333026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aNbtNNqfVqeyDe1h3wWk8Nfd8nmyi40BnxVu9QZk0rM=;
        b=zs0J5mhHQ7ACcSLkkjcQQwAGVx0kvSOPrQdJvuwWnVfU0yOgZiMrvUWHjHYCCVh4UC
         PSp0iNehZF1m1h/g1p480BRdQREYrScPBzU+bHcVZrfAlReJy6Fj+owcMWq3ECVkbiZY
         6DO2X25tNQmEP8vXDp0x4U8TPblhOvwRnv2NatJ4bufPz3EGP32/3alvtEX8U/r5OBxm
         85R8qWGlxI50wcgrE9k9z7+ghSDjYQsamFAFLc00OaI7J/NwR9Izj0x0syhZjd3hV4BF
         PQlRwHb2YO3eWu+cAq2k8u12f3XN6xyPABXsX6c10s8CYZNqwnrAxzomrpy6z7JtR1OC
         ylZQ==
X-Forwarded-Encrypted: i=1; AL+hErHsnOND/SlFh5eTaBdefw05kz3CuKAwzW4MxT102oeVQ1RuL8jfvC/nEOCLIereo43krJ+GTOuu8xyfSo0dYl0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKDFSPrbeseekC8xzbLCRHx6ClL4EyDri8KaHWK+wGf25T6CYH
	p19SFxlx6YHatWssFpO7o2LDdxY0NekwXPQ6X2gPl2sTe9uYcpSKFGgr
X-Gm-Gg: AZFdTZf4bn61Gv4Ryy737Y9fK7SAWyO6de/Rb5CmgHwxouaGv+y4+OmL2yDejmnYwnX
	KHxmhg1mUKv4SizyiZlbVuiIIpnlqI0oldTKTuEYaOhIVYEjQOjRGa5hxYbnyepNyh9nKZ2fEfM
	akcL272k9g30TsBLC6f9yGZuhPH/GtNL+HCMs7yt0bhj+oxnrgCqsRhkXI1moT1yU9STEA+ISvf
	T6dCK1zOj/YO05VmjpfzCFsOYD2lqe5Srkj2d1tOAHykOKPWLPeuPtLWuwZDmcagAyPVwqVS2vM
	qjTkVq97s9usEb/vvE/kePoxT5EKFuvjkoGq9mvq0M4SpaEmoHSoKOnh13JAfEBXZVf1UEddFBD
	B3Rjynen7URKO4k2m4NStpyL3RbS80f4/95dDUNTctOZuKJ9BECxYOVwSHEhkTmRcz+UifjglcP
	/KnyEMfDT9a+QDhYmhWTG3cK484Sxqmo/nFHU5wcfOVHBtYgnp4xPZoidm8LK/WMptOxqLrXNbp
	91HQ3jphFIYY3kKQl7sEFj6cRycbZk3qmdv2rh/L0mVbnF/N3aMfBf46yd7pPML0XT3dbQTAH5i
	MfO5ZjzMJHwx/BExGdyn+E9QF0Ve+8m2Y+kwrKg1l7uJujzNi2DgwPNn9NJfu1IgTwF7BfhKtyr
	hneMwDq41
X-Received: by 2002:a05:6a00:f97:b0:8e0:89a7:201e with SMTP id d2e1a72fcca58-8f274e29aa7mr27236017b3a.52.1798728226125;
        Thu, 31 Dec 2026 06:43:46 -0800 (PST)
Received: from DaejunLaptop.localdomain ([112.150.6.156])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm27501477b3a.44.2026.12.31.06.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:43:45 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: houwenlong.hwl@antgroup.com
Cc: seanjc@google.com,
	pbonzini@redhat.com,
	mingo@redhat.com,
	mtosatti@redhat.com,
	avi@redhat.com,
	vgoyal@redhat.com,
	borntraeger@linux.ibm.com,
	frankja@linux.ibm.com,
	imbrenda@linux.ibm.com,
	seiden@linux.ibm.com,
	gra@linux.ibm.com,
	hca@linux.ibm.com,
	gor@linux.ibm.com,
	agordeev@linux.ibm.com,
	svens@linux.ibm.com,
	nsg@linux.ibm.com,
	freimuth@linux.ibm.com,
	maz@kernel.org,
	david@kernel.org,
	tglx@kernel.org,
	x86@kernel.org,
	shuah@kernel.org,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	dingel@linux.vnet.ibm.com,
	kvm@vger.kernel.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zyr_ms@outlook.com,
	daejun7.park@samsung.com
Subject: Re: [PATCH 0/3] KVM: Don't treat guest reads as writes in the async #PF worker
Date: Thu, 31 Dec 2026 23:43:35 +0900
Message-ID: <20261231144336.444400-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231035628.GA98324@k08j02272.eu95sqa>
References: <20261223-kvm-apf-read-faults-v1-0-6264215e2c1c@samsung.com> <20261231035628.GA98324@k08j02272.eu95sqa>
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

Resending as plain text, the lists rejected the HTML version. Sorry for
the noise. The question about a Fixes tag is new.

On Thu, Dec 31, 2026 at 11:56:28AM +0800, Hou Wenlong wrote:
> For a read-only memslot, kvm_vcpu_gfn_to_hva() always
> requests write access and thus returns KVM_HVA_ERR_RO_BAD even for a
> read. As a result, KVM falls back to synchronous GUP before it can
> queue the async page fault.

Thanks for catching this. You are right, the series misses that case.

> If you're planning to post a v2, could you include it in the series?
> Alternatively, I can post the fix separately first if you prefer.

I will include it in v2 as patch 4, with you as the author. It changes
the same kvm_setup_async_pf() arguments as patch 1, so it is easier to
keep them together.

I would also like to add this tag to your patch, if that is fine with
you:

Fixes: 4d8b81abc47b ("KVM: introduce readonly memslot")

Have you had a chance to test it on x86? If so, I would be happy to
mention that in v2.

Best regards,
Daejun
