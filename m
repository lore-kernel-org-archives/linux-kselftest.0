Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010640;
	b=zn53hD5wg0dQ3GDSrt11h9XhNjYhk0HX77m6fpXNoOQ8EyNT/srRD1yRhr4yaZF5xOm0
	 l0ui+pP1dGEKW6nAXIfLVdaK1vIzKiWgr1h+9frX2DDiI8noGuazCXNEf4M0gX0Hfvz7r
	 K20IPOBByS/MSQPpas2ss3ZgMPoyFtsheIGJAxbUZH939kKJay9sqKDJcjzpRFsUjvkGz
	 ceNbc//v22ewjJ5Jyjo+pWl30p8bhCskxP8kk9DK3w3769gFgr1yGZ82UnBfhtrxJt4pO
	 8sJfljWnPQXZCFUGiTye8Nvo6UsYgUHPoeACzC42RMXcUCSYnMpTpq9znoq7cUtTO+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=I7bWUFcFg0ZYcpFcIqEwzViZVU3bXv4j1j6MOdeWV0I=;
	b=bzX21FlGVTzGHb+qNhVbjDhqk8rydC9LGT/3hn7IGttE2ABAjbKmXImokmkdn7om3BDO
	 xE7egwwblSmPll59fU6O+M2hdVrfb1JWl4eh56rIavuu0g3t0EioK2yvz3aIUWGYazv7+
	 8tEAOydKDREKm5WhXsHyj3o220RNwtZQLhVtm9BvpuukaN6CLembS715HpAAKFhucLPwx
	 s/m6V6Rnf90eZfZ1agbmdrgD/p11AyNUKfbG8wSjNt89+B9lc5lXVB3u6kkPWO039CIiR
	 AwXt21Bql6CR5Bv2BL8Si6F35UAPp3f00RkwLvUDlg4wrsyy4RAIjkpYhQx5VJuPjcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c/+SjPTW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35670606A31A
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 07:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/+SjPTW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 593AE1F000D9;
	Wed, 23 Dec 2026 07:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798010639;
	bh=I7bWUFcFg0ZYcpFcIqEwzViZVU3bXv4j1j6MOdeWV0I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c/+SjPTWMp5CuDX7sYnmG5uFSo54IXmWjDeJmYDrTOj6r3ssREkLDaEMeQOCVi69X
	 5OU+kgzR8OZC3nrtbwC5Is4Hsg2yXyq31lYNlwCY3aTyhGsx2If6gALbljY0CXoVx/
	 EiPD1sTCzTc80Y7tX/wOeM5z2jyno3xv4IzTKKOJ/zk8jYmub7apoi63chGBscYFho
	 0XWygUJAzmhXewvRgI8j15WE0lPF+KJ1bqVkYdrvbWohkpZcpWyBFlwfCCnq5X820F
	 ifIklFFgJnfWbem+HEIn2CDYZcoLGIT+P/ClWqyMAvwp18Qwmn09jDkB0cqLYPI/F/
	 ga0T2J+qTMz8w==
From: SJ Park <sj@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Lorenz Barta <lorenz.b.barta@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests/mm: cow: check malloc() return values and fix memory leaks
Date: Tue, 22 Dec 2026 23:23:46 -0800
Message-ID: <20261223072347.65676-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <eb774f10-e148-4102-9d2a-466c2a04a79f@kernel.org>
References: 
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

On Wed, 23 Dec 2026 07:18:19 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:

> On 12/23/26 03:04, SJ Park wrote:
[...]
> > Reviewed-by: SJ Park <sj@kernel.org>
> 
> Yet it will be ignored during the holiday season:
> 
> https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org
> 
> And so should you, because we don't want to encourage flooding us now with
> non-urgent stuff (and this one here has priority < 0 ) :)

Ack.  I will pause reviewing non-urgent patches until the end of the holiday
season.  Thank you for encouraging calm holidays for everyone, David.

Happy holidays!


Thanks,
SJ

[...]
