Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861462;
	b=01D7Bkdf98WxXrxbzu1Uw6kQbE7mTDjhkPhwA5LzEQHszHnZFCxKYKHmo5d3EnEX4yj0
	 luqz1UV20PJFMTEVA+eG+onQPraJTjSF97PwK5CNn2uWnubhvk3iPW7qvsFjysnCz1TmB
	 z1myLfRenxN49VrvHZDrcfAIzIBjVJyKCFEyAsDo/VhwkZKD1KLoHzaHhIZXBHQVc78Xc
	 nsazK5fH91991xCffIZPUxFCf/xnL8hu7BKT5oR+mkgsHVifqsqac36tS1HcRXKV2IMZm
	 3t59RZtclJ5/6EOcdDJAhXju6/44udZnyB8FYcLnt1mpWvgwg6AWthYts47TPyNCF9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861462;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+dgkd7/Djzu7ZuXEXZxdsRXHoPscxV+TVsR6hERoC3s=;
	b=SOTFQy28sIv2At133bx+p/sRzQ9PXveS5I9lweCZe4dpx8B/Xg0IVHBWOJvUjWCF18nP
	 nT04pY5H1cpGtQ/xSU7LlC0YrWnMc7Lj7DPdnj2sZG8cvKXl/DBgstDbbRBCYkvnNQgiu
	 5qXaMx45Svdz8+Go+Rs2RqSypKeLfErn46iyEFi38S97ozPYP8JRMtYnIEdcBuZD9SRMI
	 pdpPNCZeQ7rRu1OAxAREhQpmDJiG/JcJ4sg+FG5vwLGzWRKIfvYsh8zYtwD3o5gkECOiU
	 t3VcG8eTk5Pq5gEEAgkO+G9lmp/3Jinknyyb4ujz0WKmHWblalTACN8xv7tLqQ0dBKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Du11C1m8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58908606A32F;
	Thu, 10 Dec 2026 00:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Du11C1m8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9D6C1F00936;
	Thu, 10 Dec 2026 00:11:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861461;
	bh=+dgkd7/Djzu7ZuXEXZxdsRXHoPscxV+TVsR6hERoC3s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Du11C1m8J2eDislt8bdhf8EUgGn0+/YZHhaulgvnJv5tzED4FqXH3yjH2WuL77k71
	 N0+epdCaBIHU0WfhlKtoNDNK+GCaN/iOOHnXS85y0QzqFCqpWaxBR6o9a3IzandlDN
	 q+XbERjAQdvnVRvfJC3jQNzWaKWdDWUm686IsM0FjAmyXeJu/ucVCSoPGVa5leBiQg
	 VK+wIUry6NGgmJEm3C+nZ9TyhjqVcX2Cjc9m17MDKQ22BdQwB3rO8uocoJMMIk8yTS
	 AJXh1TVjKYWiMjbjE8ncx1lzTkREba7UBMh67NnzKDHkJe078Q6zE71oQ78Wli+Bt7
	 RaIIxYulM38/A==
Subject: Re: [PATCH net-next v7 07/14] dpll: dpllsim: Add support to get/set
 priority on input pins
From: netdev-bot+sashiko@kernel.org
To: poros@redhat.com
Cc: netdev@vger.kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 shuah@kernel.org, rdunlap@infradead.org, jani.nikula@intel.com,
 vadim.fedorenko@linux.dev, arkadiusz.kubalewski@intel.com, jiri@resnulli.us,
 ivecera@redhat.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 10 Dec 2026 00:11:00 +0000
Message-ID: <179686146032.3148.9507926800455684344@kernel.org>
In-Reply-To: <20261207120849.1074905-8-poros@redhat.com>
References: <20261207120849.1074905-8-poros@redhat.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] dpll: dpllsim built-in THIS_MODULE collision causes dpll_priv
  type confusion

--

> diff --git a/drivers/dpll/dpllsim/dpll.c b/drivers/dpll/dpllsim/dpll.c
> --- a/drivers/dpll/dpllsim/dpll.c
> +++ b/drivers/dpll/dpllsim/dpll.c
> @@ -144,11 +144,43 @@ static int dpllsim_pin_state_set(const struct dpll_pin *pin, void *pin_priv,
>  	return 0;
>  }
>  
> +static int dpllsim_pin_prio_get(const struct dpll_pin *pin, void *pin_priv,
> +				const struct dpll_device *dpll,
> +				void *dpll_priv, u32 *prio,
> +				struct netlink_ext_ack *extack)
> +{
> +	struct dpllsim_pin *sim_pin = pin_priv;
> +
> +	guard(mutex)(&sim_pin->dev->lock);
> +	*prio = sim_pin->prio;
> +	return 0;
> +}
> +
> +static int dpllsim_pin_prio_set(const struct dpll_pin *pin, void *pin_priv,
> +				const struct dpll_device *dpll,
> +				void *dpll_priv, u32 prio,
> +				struct netlink_ext_ack *extack)
> +{
> +	struct dpllsim_pin *sim_pin = pin_priv;
> +
> +	if (prio > DPLLSIM_PIN_PRIO_MAX) {
> +		NL_SET_ERR_MSG_FMT(extack, "Pin priority must be in range 0-%u",
> +				   DPLLSIM_PIN_PRIO_MAX);
> +		return -EINVAL;
> +	}
> +
> +	guard(mutex)(&sim_pin->dev->lock);
> +	sim_pin->prio = prio;
> +	return 0;
> +}
> +
>  static const struct dpll_pin_ops dpllsim_input_pin_ops = {
>  	.frequency_get = dpllsim_pin_frequency_get,
>  	.direction_get = dpllsim_pin_direction_get,
>  	.state_on_dpll_get = dpllsim_pin_state_get,
>  	.state_on_dpll_set = dpllsim_pin_state_set,
> +	.prio_get = dpllsim_pin_prio_get,
> +	.prio_set = dpllsim_pin_prio_set,
>  };
>  
>  static const struct dpll_pin_ops dpllsim_output_pin_ops = {

[Severity: Medium]
This problem was not introduced here, but the new prio callbacks make
it easier to reach, so I am raising it on this patch.

dpllsim_dev_deploy() and dpllsim_get_pins() pass THIS_MODULE to
dpll_device_get() and dpll_pin_get(). DPLLSIM is tristate, so with
CONFIG_DPLLSIM=y THIS_MODULE is NULL. The same holds for any other
built-in DPLL driver, such as zl3073x.

The dpll core matches existing objects on clock_id, index and module.
If a dpllsim instance is configured with the clock_id of a built-in
hardware DPLL, it is handed that driver's struct dpll_device and
struct dpll_pin objects, or the hardware driver is handed dpllsim's.
dpllsim_clock_id_in_use() only compares against other dpllsim
instances, so it does not catch this.

Suppose dpllsim goes live first and the hardware driver probes or
rebinds afterwards. dpllsim's registration is then first on the list,
so dpll_priv() returns the struct dpllsim_dev. The hardware pin
callbacks receive it as their dpll_priv. For example,
zl3073x_dpll_input_pin_prio_get() is called from
dpll_msg_add_pin_prio() while the pin create notification is built.
It casts that pointer to struct zl3073x_dpll and takes zldpll->lock
on it. That is type confusion and can corrupt memory or oops.

In the opposite order, dpll_device_register() overwrites dpll->type
with DPLL_TYPE_PPS on the hardware device. dpllsim then reuses the
hardware pins and their properties, and the properties and
capabilities it built in dpllsim_pin_props() are dropped.

Triggering this needs root and a colliding clock_id. However, the
clock_id is whatever gets written to configfs, so a test setup can
hit it by mistake.

How do you want to handle this? One option is to restrict DPLLSIM to
being a module, which gives it a unique module pointer. Another is to
have live refuse a clock_id the dpll core already knows about. Would
either of those work for you, or did you have something else in mind?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207120849.1074905-1-poros%40redhat.com
