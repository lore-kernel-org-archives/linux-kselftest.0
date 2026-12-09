Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782654;
	b=Mie/VG22WtEzLkPoST4cJ9ruBxvkenxzEZ6IBe1VxSaovmgRZI9F7nE1BU34A7RNmf7U
	 sIbN3uCVPWQ1jUZhrCYEmp/jHLSkbsK6fVK9xE4hy3B3f4enegegQvAuaGBIDMZNG4oi6
	 0hHtzwOAaGQVp2l3gffMt2Crtrvtm1uLKxFLyjyH34FGsePBSy1j8rvfZ2qOp3n1AtY/y
	 MTDHuqLlXRJuiEQBzi+rXCN1a9p/CFXKHfIkDG4kAXZoPdPdBxOVQTg2Xyt9w2ttdte/L
	 H0x1eS3JOqTW/Klyyb18Hc82eIccfYNoxvA72ExRB5vlLWMqcuK+D8YbuRAVPPui8pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782654;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=J0yd9GMvxKAFAf2+0QWZ3eHdvNp2globyEGyafuj6LI=;
	b=P6hxUSAnMSANgyn/Pq4GSXLw3OpCpY1MSOIuDF1eUNxgfNkzOH5UWXDv0jQ/JDz3xfef
	 J1BEBKtynEm3ekJvs2HpCXiQEDzp5tJ9/ERi6Ptz1RXcwhiZaM1sdOxNmdxyhgequu3Zn
	 vFQQtbicj3XR9wuuax5hFeFhLlrhvAN2uQayrJ885T4dwUdTuXPs8qWgQxGGA9qdhpIsL
	 INKfRlijyiBBRr0w8NuYopVS+tvn83UpVIJgQNZTCUwqdxq/FjO2x5JW2Jx4/wyST76RN
	 QCDRWGyRsoqzk+DZi0GrDUK/RnWkJ3v4uODz+0lh4DshqQ48V07I57JirTvq4AadLUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=TtNYHmcY;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b="k/D4oeTS";
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6326606A31D;
	Wed,  9 Dec 2026 02:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6326606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=TtNYHmcY;
	dkim=pass (2048-bit key, unprotected) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=k/D4oeTS
Received: from smtpauth-2019-1.uniroma2.it (smtpauth.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6B92GxOA009596;
	Wed, 9 Dec 2026 03:17:04 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id 6BF2B1202CA;
	Wed,  9 Dec 2026 03:16:54 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1796782614; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=J0yd9GMvxKAFAf2+0QWZ3eHdvNp2globyEGyafuj6LI=;
	b=TtNYHmcYPK74l/8xEPSXbRce6lNTo3DnBZswttssgJAoZVbGUzhdfW8oMgkumXMPnCboC7
	umq+KssWbNFFuIBA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1796782614; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=J0yd9GMvxKAFAf2+0QWZ3eHdvNp2globyEGyafuj6LI=;
	b=k/D4oeTSged17tsBVDE8GXyyGRgnH7JbDOMxXIewHQ3KNEH+phjkt89OOPDPoR9baQJqs9
	h0SYwPr/01hWW377ts/awYHxTIq/8Q/oWR3waoXnK4JaMvWAL8BBvDZPgj1R1ByJbEXVJ4
	kPFnx49Z2NMFp8dVQHT96KYQUT2sV1/Bb0DBNL+S/vZ0QwuA+UnTI4DqIMK4I+1nB40y/O
	x42fjeSAlAxdsBwhiJQHZD5DmyKa+wYvsVU1s6+rtCWBSsy+54VDn2kZU9jwIUsrIGGNj5
	KKQI9Zo3wBt0dcP0M9Cf3dPd3bjWYKAokc2wkdwxSS4AsTMJx00cjDNzVv4lTg==
Date: Wed, 9 Dec 2026 03:16:54 +0100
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
Subject: Re: [PATCH net-next v7 6/6] selftests: seg6: add PSP flavor testing
 for SRv6 End.X
Message-Id: <20261209031654.8eeacd3feecab0870f9401f7@uniroma2.it>
In-Reply-To: <20261207-srv6_flavors_endx-v7-6-915f36aaaa35@kylinos.cn>
References: <20261207-srv6_flavors_endx-v7-0-915f36aaaa35@kylinos.cn>
 <20261207-srv6_flavors_endx-v7-6-915f36aaaa35@kylinos.cn>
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

On Mon, 07 Dec 2026 09:25:16 +0800
Hangbin Liu <hangbin.liu@linux.dev> wrote:

> From: Hangbin Liu <liuhangbin@kylinos.cn>
>
> Add an End.X flavor scenario to srv6_end_flavors_test.sh that applies
> the same PSP policies as the End scenario, alone and combined with
> NEXT-C-SID, with every node bound through its adjacency (e.g. 4>2 for
> rt-4 towards rt-2, 2>h towards the host).
>
> Extend policy elements to <nodeid:op:act>, with <op> specifying the
> flavors and <act> selecting the action. Encode the adjacency in End.X
> SIDs, for example fcff:3::400a and fcbb:0:34a9:: for rt-3 toward rt-4.
>
> Add consumed-SRH coverage for End.X. Insert the extra SRH at ingress
> because End.X forwards through its configured adjacency.
>
> Install unreachable routes in table 90 on rt-3 and rt-4 for the hs-1
> to hs-2 policies (i.a) and (i.c). These routes make the next SID
> lookup fail if End.X falls back to End, while forwarding via nh6
> still succeeds. The route on rt-4 in (i.c) covers the NEXT-C-SID
> shift.
>
> Probe kernel support for End.X PSP and skip the End.X tests if the
> probe fails. Document the packet paths to each test section so the
> route taken by the traffic is clear.
>
> Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
> [snip]

Many thanks for fixing the $2 comment of setup_rt_unreachable(), and
for taking in all the review comments across the versions of this
series.

Ciao,
Andrea

Reviewed-by: Andrea Mayer <andrea.mayer@uniroma2.it>
