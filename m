Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238341;
	b=Yqp+cocYNNHk7uTpmeDR776DinNLFFWqJWiecUSz5RZ9LEeiASMd8euhNuKh+XkPmWle
	 HvESQ+bQo/963IU41faxeY3iq8hvuMiMljnhiGLDD5PhKlRXP9YY6jslj8Md8CfTfmAiw
	 Fntnh6wPTEGVOKNuaswLo9Re5csPVNJh2vDjOUNHkcNkaiH7QSrI2sS0Eax/9A/ye/gYb
	 SMdpxxY272eQUcJhxxBHjUPUg0xHajKOl+j/Ksj1vYb+N+osMCkrtFGuURl7RLPZQJ6jG
	 WAj8we2zb7JrlWS7jtHJQBd/WW2Ec1csqOrjLHTCkGa10IPAzOdxwvcPLv9SKWc8eMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238341;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=j0rCrVZe+xMNhsd6yJgzaOmGHyoNXFpvdnC1J56IT3M=;
	b=jogEXxPu7xidPpLE3LLJUaNoYdFcaeC2h/rctRQfdi/DOFMBTiRZUQ3AjZ5tzwQzXzHU
	 KdcHVpgsprVtCycXjfk2G5I6qA+mwXmyNAJiym8dDQ1kh+B+vrId+Zupoi3POUEvibO1A
	 +GXZ5jDOgvNXUmRcSSn7X6dv90jqsOYsVHe7sQLbZz0n4ouwBcG0O0enQrfwpR+2Ffqbt
	 mfJG3Kc09ZQ8c6fPlrmZwUa2s78/TX+wqO00WTkDBINPOb7A3A0NgWN964r+z5GH7d3xJ
	 s8ZJWtYfSEHSuXN6t5Vb/fcDcInJxRyWSvY+RdaWOucOLi0Z9Glfk8uty9SWH/gZ7aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apRrrPa4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF00606A331;
	Mon, 14 Dec 2026 08:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apRrrPa4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52E331F01563;
	Mon, 14 Dec 2026 08:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238340;
	bh=j0rCrVZe+xMNhsd6yJgzaOmGHyoNXFpvdnC1J56IT3M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=apRrrPa4KjZJOU5kBjIMw0eFk/QUKv9QKX3bkRl5OxnWr6u4WFNp1DygCM9cOpLeQ
	 zXuA/rRvftrdp2QVvfDU6cTCWVtvSl7PPuMVtx4SD3V3OQNNMA0YjOIP9T8rkZoscZ
	 NhSVCFbORpXy8GV9l2lf8jrIpBLbJQt6UHBiRVWxNRYhxCvzTL8IX959SEpZaC/r/1
	 0p0pDZwQjA66wWrLNbxFECQuaaFqR+VEyYY4bpyaRwUnHC7Ikagf5luHTrnI0MVC+B
	 oaiFex6HxtnL19AZjLJY3mebaN8q1pAU0omsoavW8RFbGxQfpayKIKDKzX0XKQcpWf
	 y6swzWI/yxomw==
Date: Mon, 14 Dec 2026 10:52:14 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "longwei (I)" <longwei27@huawei.com>
Cc: pasha.tatashin@soleen.com, pratyush@kernel.org, shuah@kernel.org,
	akpm@linux-foundation.org, linux-mm@kvack.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, hewenliang4@huawei.com
Subject: Re: [PATCH v2 1/2] mm: memfd_luo: pick up seals added after preserve
 at freeze
Message-ID: <ax-uPmVcmqiNYUeP@kernel.org>
References: <20261130023247.2728481-1-longwei27@huawei.com>
 <20261130023247.2728481-2-longwei27@huawei.com>
 <179716038181.3624414.4279812146678345240.b4-review@b4>
 <268789a4-4305-445a-991f-33c36ec09c1f@huawei.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <268789a4-4305-445a-991f-33c36ec09c1f@huawei.com>

On Mon, Dec 14, 2026 at 02:37:35PM +0800, longwei (I) wrote:
> Hi Mike,
> 
> Thanks for the review. I agree with your points below and will address
> them if we keep the freeze-time re-sampling approach.
> 
> However, Pasha suggested a different direction: disallow altering a memfd
> (including F_ADD_SEALS) once it is preserved, which would make the
> freeze-time re-sampling unnecessary and remove this class of corner cases
> altogether. I've replied to him separately to clarify the exact scope and
> errno. If we go that way, this patch would be replaced, and the points
> below about the freeze path would no longer apply. I'll wait for your and
> Pasha's input before respinning.

I agree with the direction Pasha suggested, let's continue the discussion
on that subthread.

-- 
Sincerely yours,
Mike.
