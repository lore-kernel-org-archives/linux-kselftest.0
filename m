Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227806;
	b=gpmULWQQ5hfW6RtiNt/9Dwd7jXq1iWRRYOkaeoRXFYuWmgmZp4H19FtoOYy+aDBcHn/D
	 KVXuqidZINW4H8yOX0ljx8nAIAZxk5hyeZm1Z8WIjQRYuSuellLwaFxzJ5+Z4eCoKz5UI
	 MJVkS0K61SIKEHkvdNyltEFKIiPt7L+GUNegXuP+v4Rhd37xyy7evX+2X+2F9dh7b+Fue
	 6UVL27JYM6ubToDW6Ge7kVe6+Ur98WSX693w+E9ebyJL/YWxehcGnqRW4J5J/e4hOtpqC
	 rc59GVLGCOljP+/scDhtQw72ONw3PDt6AT/I2plrkn8Lc54PBWbpRYq95OkZhT5D+vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227806;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=WONrNfUK8kvygi24uB9yOfI1lPEOfZbyETQsxk7smwE=;
	b=zB7pwh2fAgsLLSQhC8i+IVAQEUql0WvHvOQVQV25YqKjPLB7x6GhwgJQeJJDyQ1F0nn1
	 Cytad2VyFWeN4+VRDc9zrGHqhpc7sGDFJDOmIGcqFBwRUygu/xB4YeRPM+goC9hq2PcCZ
	 WwCIPTN0JlfEMboNPzpDfEQzC2yLt5p6SE0KEs6aPIQUmnyylbB+F4YpLFijpqjCEZbF0
	 eqhiuXFcCZb4hG0B7i1MP3OQ/eJ/Xl0LQ0A7WW1bo7J4bylbEoVfjpmm+O7o8gRBbzK0R
	 YgQMs14cD+FviipPc5AajeK6No45sl3+DPU38xCxqHvHp9mYjqmpxhGBeleqQj8Z4ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gHfESMZ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25769606A322;
	Wed,  2 Dec 2026 16:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHfESMZ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6F961F0089B;
	Wed,  2 Dec 2026 16:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227805;
	bh=WONrNfUK8kvygi24uB9yOfI1lPEOfZbyETQsxk7smwE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gHfESMZ/n3C2oZSu+YudnI0eoHTQTlV+atzE5QVgU2VH/GAFfwaczRNw88lLNBrP2
	 N+p9tXAl30TcpXHNlBlDqzL3GfHn3XBEzrdYG27WH9ORcFmQVzAK3BPnvkg+8QdU9i
	 t33vd/yDHKdof8EghKXB7x7pRxn/OCsRkUG3pPKUxEfZV0uvBVU4ibgLfAX1DLR7X8
	 ehlQkn2jzrqI5Xcjd8TYepF/7Sx9CWgcaRYW00zqPBNPDGzJfUI87GtUK0JQQsgCdb
	 /O5w74qeSDwvMiojQAenjehoKqAI/d4+1vWtd6ogHfkwQvGNPiOEJiz9D0oATrfd8k
	 CnblFlNivIfgQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE92C3808235;
	Wed,  2 Dec 2026 16:10:05 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net-next v2] selftests: net: sk_connect_zero_addr: fix
 mislabeled connect diagnostic
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179622780450.2029559.2633663809608397416.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 16:10:04 +0000
References: <20261124214736.13398-1-emmaonana18@gmail.com>
In-Reply-To: <20261124214736.13398-1-emmaonana18@gmail.com>
To: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, shuah@kernel.org, linux-kernel@vger.kernel.org,
 skhan@linuxfoundation.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue, 24 Nov 2026 22:47:36 +0100 you wrote:
> The connect() failure branch reports "bind fd2", copy-pasted from the
> bind() block above. Name the failing call.
> 
> Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
> ---
> v2:
>   - Drop a stray line that crept into v1's diff hunk.
> v1: https://lore.kernel.org/all/20261120063011.21557-1-emmaonana18@gmail.com/
>   - Initial posting.
>  tools/testing/selftests/net/sk_connect_zero_addr.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Here is the summary with links:
  - [net-next,v2] selftests: net: sk_connect_zero_addr: fix mislabeled connect diagnostic
    https://git.kernel.org/netdev/net-next/c/020b1fd8f186

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


