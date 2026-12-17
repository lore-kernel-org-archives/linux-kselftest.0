Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467966;
	b=m42symT4O0LDGdtG3XIz80HiMDxi36u9pl+Utj+wN3vJpAO3IDB28zwkGSrwErZZ7xeP
	 XTy65YYnFuW00ZAp5sQ2Oq8x4TRhzj7VcfyGAp57QVIV/O55AWF5Oc81k8IXW4GwSLyeu
	 g+84B5Tsw2cOUgFxK1ZZmziX37VdMkm1ccqeU65iHpDpweSpJ/w0qDvzRImuWXVmbdeXT
	 YJjG/wmmosFIKk4hZ42ABo+AdgFjAwbDV0PKAb7MGcYq5fotcUqSa0bnh9JcB5bFBhCmS
	 TO4gO8Mu+3+TcWnAMvQJC+V8YIYDDUozxZqjbgwaAgzvcfV6utr3FzjVpMIiXRMesTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467966;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JCOY/m+tqDxbnIejYXo9nHyirorcfky14GFgWQetVig=;
	b=VaayoSIJsB0G5AIbqY9+USYhu/0ZmyJ1Ac1PRUq9BmXg/SnBOBAgBZI6mssKPW02Rbev
	 nAu3K0D7c/4EKvekpjGbrUfu+ISm7kJQ0qdKquG0EaJUQyG/ahSeC6zOWy8of1LCMPgpS
	 3zS8cg9zHfoRwkGX7bKQvAvfjH1VBJx/P+HEa0g95xtnUJhQ42EffE33rqxaKaESdymOp
	 p+ui1/3iDau4WlImofJbZHGXtnISeArRUD8dQ9gN5KrDnYFPIG9YMcX8F3Ae3rX5JLyYa
	 qEf5ESKJzZu1Z1RDDpwXYNjD4E37UleGM61rLepV7BwCpafq2Tu1HaoCMd2iwNSTsUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZpPZ06w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 861E4606A31D;
	Thu, 17 Dec 2026 00:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZpPZ06w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 173B51F00936;
	Thu, 17 Dec 2026 00:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467966;
	bh=JCOY/m+tqDxbnIejYXo9nHyirorcfky14GFgWQetVig=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nZpPZ06w+H/PE5DlqafpE9FmNpl8HOhkV3PLwnFrbcD8QRbEa+430uZhHGO4f1OmE
	 RYTiUjBx1jZYR0gtdml/Vlj/t4w49khYqhFHYqXrxkSsrMgOtU6Rc+tYiHYXbCQYyg
	 atj+Ntgquv2u3ELCEECThUSSRQT2sXmXR6A4/L14RT2bZa8Y7vNBnj48gM34+P2GPo
	 N6NtqQlhdDxHE9NqysxE+HoNwHvoKk5gl67it6Lze5XhYOQevRRADub/vUWYGuPwKL
	 74tWeZrYfDpq+Mtppj9tWnPdppzv/Z/MLt/y3+1708gMQDdLyWse8yrWlOlsNxreV2
	 4qJqMFe31F+1Q==
Date: Wed, 16 Dec 2026 16:39:25 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, "David S .
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Shuah Khan
 <shuah@kernel.org>, linux-kernel@vger.kernel.org, skhan@linuxfoundation.org
Subject: Re: [PATCH net-next] selftests: net: socket: fix inverted failure
 diagnostic
Message-ID: <20261216163925.4f3a1b42@kernel.org>
In-Reply-To: <20261120005102.18132-1-emmaonana18@gmail.com>
References: <20261120005102.18132-1-emmaonana18@gmail.com>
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

On Fri, 20 Nov 2026 01:51:02 +0100 Omokefe Emmanuel Onanaroghene wrote:
> When socket() succeeds but the test case expected failure, the error
> branch prints "expected success got err" with strerror(errno), both
> backwards (reality is "expected err, got success") and stale (errno is
> meaningless after a successful call). Mirror the sibling fd<0 branch:
> name the expected errno via strerror(-s->expect).

Applied, thanks.
