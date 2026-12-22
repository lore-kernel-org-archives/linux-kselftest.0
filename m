Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979313;
	b=aXGLs4wlu9+nJypJwN9RYOsaLU/jXdlh7n5aqUbZz5ozANHsfH5GL5IbOyJ+senEJsWW
	 2KEUYoc/Of18/iqPUrp6PP7azDa6l7TOrp7KWn6+W72e84VzxRtM+kbsQEHvj1HIIP5kB
	 j1rFjAUrK+WpPkoFMhfwaSY/xIkWb8wnFyGbkTiPakICx5o2NhtN2ciwtxIMnYDGWBQES
	 6+lfkfu+kxQxjsFKEnX8jNjbjy3x51+TSkXImcaC0CxYS5fDHK4YJ1DJo4+hfCYtqfhuG
	 LxSIgBHHlefH/AbbUayl0fIqwyCAfN6VUqszYBw1Rdy2GOu/MOdHJckDtPkbFZNdNhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979313;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YTbFuOZr3iJvP6EwFQe1pY7tS/YqFkJIywNS0rmfzLI=;
	b=swNOeiwCkhDpE9F2OUm/UVjsKyJYrY5FEy/pASQ4QHJLsFsZxpt+2OWgK8rpBN7fTJxw
	 5BZeH0PiK8Ygiz/BWNTwMpkJ+Me1z7P248E4WwlbLly2R70/nOMgUcZEub6saUuRdBMDG
	 I4/NdTnVi/cBIzfpPSz28cppFAMxrixuwCWtLmHaHiPZyIn10NxsS6bONev8H/p1x3Iyp
	 Jnv9QX/u4dqPEdMzm9QPuX8ZgHKur4z5YdknhRBZsQVDuBHfRvkR51jASwwR6sFpjWAdf
	 TX99C5/BLROC9IZgdr3TyaqMobjnlxnV2YRV2DTlCLbCEceaGdsQ8escU83rCyLvprQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cvzsms+0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E475606A31A;
	Tue, 22 Dec 2026 22:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cvzsms+0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E56C1F000D9;
	Tue, 22 Dec 2026 22:41:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797979312;
	bh=YTbFuOZr3iJvP6EwFQe1pY7tS/YqFkJIywNS0rmfzLI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Cvzsms+00QjXo02ZKeTSX8R7HlW/jDLhqWXvhfyvwZGmtfA/TINkK3wn3YOGwJbho
	 6grCnzIBouEK5B9c6ZPYCh1QoTiNwG9tU9uyN4zr0v02irgyxPScxLKwF9Drm16qYK
	 31Trv8sLF1t2+tDsTJouADAd1uqgUcFCscJFGm8tQPa0iC16EabMUUt0Yn2CNFcJtX
	 2agt0XRN6We1gUm7czpvg0tnHrd2IEcRCL9wNye4G7ZZH54sEymKgw2zFxQXYU+8h4
	 fJQX0gHm9PhNm3ga7QhDO3UtMbL/hDcOkSaRn0xXmqhT/0rAdqmX+lp1hKtml83lzJ
	 UeNGVZWNddFUg==
Date: Tue, 22 Dec 2026 14:41:51 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Prateekshit Jaiswal via B4 Relay
 <devnull+prateekshitjaiswal73.gmail.com@kernel.org>
Cc: prateekshitjaiswal73@gmail.com, Kuniyuki Iwashima <kuniyu@google.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan
 <shuah@kernel.org>, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net] selftest: af_unix: Fix race in so_peek_off
 two_chunks_overlap_blocking.
Message-ID: <20261222144151.7b2c891f@kernel.org>
In-Reply-To: <20261215-af_unix-peek-off-race-v1-1-5d14e02dbf74@gmail.com>
References: <20261215-af_unix-peek-off-race-v1-1-5d14e02dbf74@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 14:06:56 +0530 Prateekshit Jaiswal via B4 Relay
wrote:
> two_chunks_overlap_blocking fails intermittently in netdev CI
> (about 7% of vmksft-net runs):
> 
>   so_peek_off.c:197:two_chunks_overlap_blocking:Expected 'aa' == 'aabbbb'.

This seems to weaken the test but okay, the flakiness was annoying
