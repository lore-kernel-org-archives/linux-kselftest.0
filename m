Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853600;
	b=mctRI5mK1I2NtcyfDN8s/JLxlPlQAsVQaIcW6hHzSG6veN/bGXwsyT4iDBeSh7l3ZQaN
	 6ZCUEFcLkzL6WbDgnsjRwfS+o5P6LgUNti6dbW7L1HzgadKgm+VUUEwAE3wrZTiJ3N6hl
	 zV8cIZyR9rb/1CbTbbCr0NR1xlD5nTElq5CFiKIx1nOWfl/MFzciNthR5V+PtQnRs1pe2
	 NxfCoytQvXdnvVPJqzDyvJVHZFllnThrJ0Iv27MuuJsJ3I7R4dZA6aL92jWiGOdCkPhbi
	 SNKSy3hnlP2cr+ULMd/CQfeJFdstIzewC5J0Y+XYkxxRzxMYN/nWUkQjMyHAqUYS71Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853600;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=gvsz0GsI25OGJG0QgAlC9+yrweaOVIdoKEuutcKItn4=;
	b=L8cdLHjlsTJVaV6oNW9PskSUsFORELmXsGQINzoSu8mhKqVZo71fJI+lvXW4RzAnpTot
	 vqymchVnr/VKtkFKgFvvTt6fIAn8tIvx5hxmTch4oUER6NZnSa5jZ+g9MxrGVokgy01Qq
	 te10/vPW8IngmnYYZBFoI2Wi7l9qJD3SPcwKyD98HeeGHO58LVJkwbXZcYDC8BlakXINo
	 lt8TuOIaxlNhd9VuAjqAPszn7U0mRKcQWiW2fIg7DPPlEC6LfEk46Jt1nZ2jg2k5JXcri
	 NqNRYg1uZjvRqHqfVb1PqDENnpLoJIiGd94ZkZ8tnUfljnPvEfxFek9BgU1aa/63luw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehRTnHvJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB918606A31A
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 22:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehRTnHvJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D9511F00936;
	Wed,  9 Dec 2026 22:00:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796853600;
	bh=gvsz0GsI25OGJG0QgAlC9+yrweaOVIdoKEuutcKItn4=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=ehRTnHvJgzrLQ34JwZl4bXJN+C6tHfQpIQt9ay9FNHAVNW48k5pQu8sRGvkbggjLb
	 v4hW+Jm5jMFQbL85+L3Bag0zxAOXutsGfVfmSyeZ8TlGYil1kFelNFysXJwRgRyOLx
	 Z4vOZiR8NJBBnGzJXxx7KjwwbwJ0CVGU0Z0cxe8gQbkAVgRIh1VTq/WIyRg7TVK4R9
	 0truX9UqZPqILDnbYKlwMj8yhVF/lAfngu0Ow3iiwh5o11YshNUiBhvs+UpmD6e0gp
	 Uz+j5/V3wKvhC63ycUCTx6hGClRP2uEKOJvQAde6tATKzzA4clwprpYJLDFUAL5Ktx
	 3dlOmWnGikhdQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 83DCE780043;
	Wed,  9 Dec 2026 16:59:59 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 16:59:59 -0500
X-ME-Sender: <xms:X88Za3onCxKud3z4kQBUI2L8D0Qz5tKuo9K_gZK1LoiwBUPB2hTD8w>
    <xme:X88Za8c-PsDV8uQt7bvNPNWoOVi6EN67hppt9PgOK4sI4Xfxy1QNBXTFbzGr3BOKq
    QWHdOJGqFoVfPLh85E2AD8DxucGZRJZb3nrU4h-qQvq8KL7Yk1U5IRL>
X-ME-Proxy-Cause: dmFkZTFgITzZ8nfYORVIEbo43jn08OFv16O3rwTqToIjYYyYTssOYgFLiUUiyOpajgq1ev
    y8SLdfN2Si4tU5KR5poKW7AbQYhnZ+OsiQ8w3854l/q4CNRHdPzqkE9THsVIjP43tyX1ji
    PHNd5KOIz2ZZL44JS0EgBny7WVv+Kt+fZpqOfgt2M2JLoGYZ8zDACSZHEIGuntv3V1KOJx
    KOdF/9ms+cIKh3OW/ZLllTNZLEKags2J6xyoCbwzf1Lo9mMifMmajsWhg44TxT1WwYjDNi
    3hNgckkLqpDJZDYPR+y/92wH5ulfIhFJY7ocRwmCquOwHeNjauDRF+N9JB/DGxyalUewQ4
    Znn3kxrXvKe5493H2nPjsgtiBR6q6Nl3cuC69kl0K1nm1SKhXDz0702cc0lhDKUAsGGOEf
    /whCeKgLmTcSngIsIYC/IQptqLfZlp430D7nR//vyITB3rhFOoX3AzKbe2LAePrheJDMSU
    7xHliC0anYEKDcPRVI4xdRcLamqaYZxpKEnC3UUDb2FQvth6tCsBM5PrUv6lbylZwN3RI7
    YOVYISYSJLW6wslu0spOoEgc8M1TZephi5rQuNQYAQPjua+uOvXVIblf4aijNjiDjXyzF1
    wxdy6zghWV9sdWV4b9OFt8ZU27ZVrYT7lDuf1hFNRydGam90Go/uJ9+JZQHQ
X-ME-Proxy: <xmx:X88Za-SpaXvXRBEWiPEqGprbKvzVs7eFyCL5PsSDqYwBjqv45kLopw>
    <xmx:X88Za54y_2sosVZUd2IKO-t36mJIaEZjVfiFRXZdvCmNBw4loaNIpg>
    <xmx:X88ZaxYphpsbHUJgM24BA-NwFv5GkJ0xp6EMB2xfrAI91XC1xHAV4w>
    <xmx:X88Za9bfdvszdDTTO7AP3y57i1k_XJs1bL9Ncyf48GX4ITs-jnknTA>
    <xmx:X88Za01ZbOc05G2ZdfuhAAZavUJgFpE0vVbKfzLQ3LQOsq_aSw41nOKx>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 2FA79F60088; Wed,  9 Dec 2026 16:59:59 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AYdJPS_l6_-o
Date: Wed, 09 Dec 2026 16:59:38 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Rishikesh Jethwani" <rjethwani@everpuredata.com>
Cc: netdev@vger.kernel.org, "Jakub Kicinski" <kuba@kernel.org>,
 "Sabrina Dubroca" <sd@queasysnail.net>,
 "John Fastabend" <john.fastabend@gmail.com>,
 "David S . Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>,
 "Simon Horman" <horms@kernel.org>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 "Willem de Bruijn" <willemb@google.com>, "Tariq Toukan" <tariqt@nvidia.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Jonathan Corbet" <corbet@lwn.net>,
 "Stanislav Fomichev" <sdf@fomichev.me>, "Joe Damato" <joe@dama.to>,
 "Alice Mikityanska" <alice.kernel@fastmail.im>,
 "Randy Dunlap" <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, stable@vger.kernel.org
Message-Id: <6bc7bede-4103-48ee-8b3e-8cac40751d42@app.fastmail.com>
In-Reply-To: 
 <CAKaoeS1Z0tC8Z7YFC-UrmMdR_taGLLXG-rNAe5ykavFxUmCh4g@mail.gmail.com>
References: <20261209030310.1207320-1-rjethwani@purestorage.com>
 <20261209030310.1207320-2-rjethwani@purestorage.com>
 <1796814038.1.18709.0@kernel.org>
 <CAKaoeS1Z0tC8Z7YFC-UrmMdR_taGLLXG-rNAe5ykavFxUmCh4g@mail.gmail.com>
Subject: Re: [PATCH net v4 1/7] tls: device: keep tls_sw_fallback() from encrypting its
 own output
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 9, 2026, at 4:49 PM, Rishikesh Jethwani wrote:
>
> Hi Chris,
>
> Thanks, the race is real. The application's own racing send() going
> out in the clear is defensible, but TLS record data must not.
>
> tcp_write_collapse_fence() only fences the tail at setsockopt() time,
> and tcp_skb_can_collapse_to() checks only eor, so the next record lands
> in the racing sender's unmarked skb. A TLS-side fence can't fix it: the
> TLS push itself can sleep in wait_for_space partway through, so the
> check has to be in the tcp_sendmsg_locked() loop, as in your change.
>
> For v5 I'll put your patch first, with Fixes: e8f69799810c ("net/tls:
> Add generic NIC offload infrastructure") and Cc stable, and reword
> patch 3's commit message, which assumed the fence was enough. May I
> post it under your authorship with your Signed-off-by, or would you
> prefer Suggested-by?

I'm good with everything, but if the fixes fit into an existing patch of yours,
you're welcome to just steal them.

-chris
