Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796011451;
	b=SN1lkYQvvj/Tzc8/q7ttHhc2UEtD8Wv+Flqo67tp9InBW7Zxdv9oIyf1nrNwlDqtKUWP
	 vGxqPEXsbxVwBFKWQm85qT5yoA7lf7ndIS2+7S45uu3p92D4Jnr4bb7C/OcxUE1X3bdF6
	 AuHlkdu7oLbLcF9VToh7OVhGuqZwOs8RrHeVtKsRVderFlTkkxkQojximt1faq+cyyFzl
	 OOR/GvBzDiTu5l8JD/qZqUOwYftrKnQjCD92gVX8TWtkMXiJr1RxzDUpKOtpPf0R0pcIe
	 ilvKvXQwmi9JNu2Ha9ZF70euMy0QHwFLOxhj8vZ91er4cpIDcW/4xgYRynUDR5j5r8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011451;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=CZA7RskVAIXf3pECHUTBbR276OseEugsdiQJqOwwDNI=;
	b=bVZREhU9mv52BN74lS1a+Gdn+OA/asXbYy53ccTeNgnBocw0zQB/I/nItPx9evYnc8Rz
	 iy0cx9i0sKTzJm5ZAz8pe3b9M/3BTsJPYdmel5028bywVORxKmesaDSAPmxd5D0K6K6Pz
	 aZRW2S7+dj8YFSj/c+2izS5wsXTFf/JWRWf0LSBONQB+r3ovzccif6PzLBnbrVZAZOkbB
	 sbqjoLbwU2gMS4NJ08/Dy83YVJXLStORkDwCI7ZPmZVAxD6Y42Y7WZzZ7k4C1IkNSauK6
	 dVqk+wzoCKLL8DsRjntKLbNC5xVCTUhqEFOdG5q6qluUFOOaZBir/Ld2MebqbcaaOjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=dXqk6MLM;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=N3VLKXJo;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BDDC6606A31C;
	Mon, 30 Nov 2026 04:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDDC6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=dXqk6MLM;
	dkim=pass (2048-bit key) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=N3VLKXJo
Received: from smtpauth-2019-1.uniroma2.it (smtpauth-2019-1.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6AU43epA003497;
	Mon, 30 Nov 2026 05:03:45 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id 4F1541206DD;
	Mon, 30 Nov 2026 05:03:35 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1796011415; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CZA7RskVAIXf3pECHUTBbR276OseEugsdiQJqOwwDNI=;
	b=dXqk6MLM1KVxRvrugi204VV4isvC4G8vva8ou+RoHRfUgjcBFyhT0astg97Wl9xMYokmLG
	O4r2KRrXX5A1lYCg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1796011415; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CZA7RskVAIXf3pECHUTBbR276OseEugsdiQJqOwwDNI=;
	b=N3VLKXJoFhlU6J5As0FzZlSmflFcZS+blJqlnOWyzVkxyAOxY3k4RYfMkmNOZuBryyLwzR
	Z8Q3QJJ6vaxqHCT9SC1Mlhf7roKTL12K8Ulk0eubaI6C855BBHxDIZPXfMOaal1XrjOrTb
	RA3pLQ0wW088iOUMvlWww3ZZkzrFCod7t0m70YmlqhkFfT1ErYzCJu13aswAWFX3XkTHiL
	xTNz6+nv/meDxXxwZX2M6iYgWiZJcA4cneAl32IeYSdnQHT+NzIqm63JortS/RKq2c/YrG
	ShBZJCOx3KSjH/AUBv9PhpASbR9WwLgFuCGXHXVbcHIZKGuU+W2j3OfTe9UubQ==
Date: Mon, 30 Nov 2026 05:03:34 +0100
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni
 <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        Shuah Khan
 <shuah@kernel.org>, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        Hangbin Liu <liuhangbin@kylinos.cn>,
        Stefano Salsano <stefano.salsano@uniroma2.it>,
        Andrea Mayer
 <andrea@common-net.org>,
        Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net-next v5 2/5] seg6: add RFC8986 flavor support for
 End.X
Message-Id: <20261130050334.7f48f9a1c91f97324d483d59@uniroma2.it>
In-Reply-To: <20261126-srv6_flavors_endx-v5-2-4d8232eec404@kylinos.cn>
References: <20261126-srv6_flavors_endx-v5-0-4d8232eec404@kylinos.cn>
 <20261126-srv6_flavors_endx-v5-2-4d8232eec404@kylinos.cn>
X-Mailer: Sylpheed 3.5.1 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: clamav-milter 0.100.0 at smtp-2015
X-Virus-Status: Clean

On Thu, 26 Nov 2026 14:27:24 +0800
Hangbin Liu <hangbin.liu@linux.dev> wrote:

> From: Hangbin Liu <liuhangbin@kylinos.cn>
>
> The End.X behavior only advertises NEXT-C-SID and falls back to plain
> input_action_end_x_core() for anything else, so "End.X flavors psp" is
> rejected at present. RFC 8986 defines PSP for End.X as well, and
> end_flv8986_core() already implements the flavor dispatch used by End.
>
> Add SEG6_LOCAL_FLV8986_SUPP_OPS to SEG6_LOCAL_END_X_FLV_SUPP_OPS and
> process flavors in input_action_end_x() the same way input_action_end()
> does. With no flavor configured the behavior is unchanged.
>
> Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
> [snip]

Reviewed-by: Andrea Mayer <andrea.mayer@uniroma2.it>

Thanks,
Andrea
